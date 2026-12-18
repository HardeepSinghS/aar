#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Local PySpark 2.4.8 (Python 3.7.9) runner for AAR Entities (26 packages; EXPERIAN_INFO inlined as CTE).

Reads untouched production _Load_*.sql files from aar_entities/aar_entities_pyspark/,
loads input Parquet datasets from data/inputs/<schema>/<table>.parquet, executes all
26 packages in exact topological DAG order, and writes:
  - 23 interim tables -> data/interim/my_eprd_tb_fcc_cdd/<table>.parquet
  -  3 final tables   -> data/final/my_eprd_tb_fcc_cdd/<table>.parquet

Usage examples:
  python run_local_pipeline.py --init-folders
  python run_local_pipeline.py --check-inputs
  python run_local_pipeline.py --dry-run
  python run_local_pipeline.py
  python run_local_pipeline.py --start-from PKG_ENT_ACCT_RISK_PRFL
  python run_local_pipeline.py --only PKG_AAR_CUST_REVIEW_SUMMARY
"""

from __future__ import print_function

import argparse
import csv
import json
import os
import re
import shutil
import sys
import tempfile
import time
from types import SimpleNamespace


# ---------------------------------------------------------------------------
# 33 physical production source tables (schema, table)
# ---------------------------------------------------------------------------
EXPECTED_PHYSICAL_SOURCES = [
    ("my_eprd_tb_fcc_cdd", "cdd_mo_acct_bal"),
    ("my_eprd_tb_fcc_cdd", "cdd_mo_acct_lmt"),
    ("my_eprd_tb_si", "si100001_cbs_medtl"),
    ("my_eprd_tb_si", "si106006_svg_safjrn"),
    ("my_eprd_tb_si", "si115002_remt_fttext"),
    ("my_eprd_tb_si", "si115004_remt_iwttext"),
    ("my_eprd_tb_si", "si557001_crr_risk_rating_approval"),
    ("my_eprd_tb_si", "si557005_workflow_instance_mgr"),
    ("my_eprd_tb_si", "si640006_d_cpdcrd"),
    ("my_eprd_tb_si", "si640012_d_cpdstmt"),
    ("my_eprd_tb_si", "si943001_ref_fcc_bank_origin_txn_code"),
    ("my_eprd_tb_si", "si943002_cddc_aar_case_gcif"),
    ("my_eprd_tb_si", "si943004_ref_fcc_sensitive_kw"),
    ("my_eprd_tb_si", "si943006_cddc_info_company"),
    ("my_eprd_tb_si", "si943007_cddc_officer_company"),
    ("my_eprd_tb_si", "si943008_cddc_shareholder_company"),
    ("my_eprd_tb_si", "si943009_cddc_financial_company"),
    ("my_eprd_tb_si", "si943010_cddc_info_business"),
    ("my_eprd_tb_si", "si943013_ref_cddc_industry_type"),
    ("my_eprd_tb_si", "si943014_ref_fcc_country_list"),
    ("my_eprd_tb_stg", "s943015_aar_ref_writeup"),
    ("my_eprd_tb_utl", "tran_ref_core"),
    ("my_eprd_td_hdp_transit", "acct_mo_snap"),
    ("my_eprd_td_hdp_transit", "cust_mo_snap"),
    ("my_eprd_td_hdp_transit", "prod_mo_snap"),
    ("sg_eprd_tb_si", "si553001_trt_cross_reference"),
    ("sg_eprd_tb_si", "si553004_trt_party_corp_profile"),
    ("sg_eprd_tb_si", "si553013_trt_party_financials"),
    ("sg_eprd_tb_si", "si553014_trt_party_global"),
    ("sg_eprd_tb_si", "si553016_trt_party_local"),
    ("sg_eprd_tb_si", "si553017_trt_party_party_relationship"),
    ("sg_eprd_tb_si", "si553022_trt_party_watchlist_match"),
    ("sg_eprd_tb_si", "si553048_trt_industry"),
]


# ---------------------------------------------------------------------------
# 26 PySpark packages in exact topological DAG order (Levels 0 -> 7)
# Each entry: (level, pkg_name, target_schema, target_table, tier, pk_cols)
# ---------------------------------------------------------------------------
PIPELINE_DAG = [
    # Level 0 (EXPERIAN_INFO inlined as CTE inside PKG_ENT_CUST_PRFL_DLY_SNAP)
    (0, "PKG_ENT_CUST_PRFL_DLY_SNAP", "my_eprd_tb_fcc_cdd", "ent_cust_prfl_dly_snap", "interim",
     ["cal_dt", "gcif", "ucif", "cust_id"]),
    # Level 1
    (1, "PKG_ENT_CUST_ACCT_REL_DLY_SNAP", "my_eprd_tb_fcc_cdd", "ent_cust_acct_rel_dly_snap", "interim",
     ["cal_dt", "gcif", "ucif", "cust_id", "acct_id", "acct_num"]),
    # Level 2
    (2, "PKG_ENT_ACCT_REV_REF", "my_eprd_tb_fcc_cdd", "ent_acct_rev_ref", "interim",
     ["cal_dt", "gcif", "acct_num", "rview_mo"]),
    (2, "PKG_ENT_DV_TXN_DTL", "my_eprd_tb_fcc_cdd", "ent_dv_txn_dtl", "interim",
     ["cal_dt", "txn_dttm", "chnl", "gcif", "ucif", "acct_num"]),
    (2, "PKG_ENT_MO_SUSPC_CC_ASES", "my_eprd_tb_fcc_cdd", "ent_mo_suspc_cc_ases", "interim",
     ["cal_dt", "gcif", "acct_num", "rview_mo"]),
    (2, "PKG_ENT_MO_SUSPC_LN_HP_ASES", "my_eprd_tb_fcc_cdd", "ent_mo_suspc_ln_hp_ases", "interim",
     ["cal_dt", "gcif", "acct_num"]),
    (2, "PKG_ENT_REMT_TXN_DTL", "my_eprd_tb_fcc_cdd", "ent_remt_txn_dtl", "interim",
     ["cal_dt", "gcif", "acct_num", "txn_dt", "txn_ref"]),
    # Level 3
    (3, "PKG_ENT_DLY_ACCT_TXN_SUM", "my_eprd_tb_fcc_cdd", "ent_dly_acct_txn_sum", "interim",
     ["cal_dt", "txn_dt", "chnl", "gcif", "acct_num"]),
    (3, "PKG_ENT_DLY_CUST_TXN_SUM", "my_eprd_tb_fcc_cdd", "ent_dly_cust_txn_sum", "interim",
     ["cal_dt", "txn_dt", "gcif", "ucif"]),
    (3, "PKG_ENT_MO_ACCT_ACTV_SUM", "my_eprd_tb_fcc_cdd", "ent_mo_acct_actv_sum", "final",
     ["cal_dt", "gcif", "acct_num", "rview_mo", "cat"]),
    (3, "PKG_ENT_MO_DOM_TXN_SUM", "my_eprd_tb_fcc_cdd", "ent_mo_dom_txn_sum", "interim",
     ["cal_dt", "gcif", "acct_num", "rview_mo", "chnl"]),
    (3, "PKG_ENT_MO_REV_ACCT_MTRC", "my_eprd_tb_fcc_cdd", "ent_mo_rev_acct_mtrc", "interim",
     ["cal_dt", "gcif", "acct_num", "rview_mo"]),
    (3, "PKG_ENT_REMT_CTRY_CNSTY", "my_eprd_tb_fcc_cdd", "ent_remt_ctry_cnsty", "interim",
     ["cal_dt", "gcif", "acct_num"]),
    (3, "PKG_ENT_REMT_CTRY_DIST_CNSTY", "my_eprd_tb_fcc_cdd", "ent_remt_ctry_dist_cnsty", "interim",
     ["cal_dt", "gcif", "acct_num", "dr_cr_ind", "ctry_cd"]),
    (3, "PKG_ENT_YR_REV_CNTPTY_TXN_SUM", "my_eprd_tb_fcc_cdd", "ent_yr_rev_cntpty_txn_sum", "interim",
     ["cal_dt", "gcif", "acct_num", "cntpty"]),
    # Level 4
    (4, "PKG_ENT_MO_DOM_CNSTY", "my_eprd_tb_fcc_cdd", "ent_mo_dom_cnsty", "interim",
     ["cal_dt", "gcif", "acct_num", "rview_mo"]),
    (4, "PKG_ENT_YR_DOM_CNSTY", "my_eprd_tb_fcc_cdd", "ent_yr_dom_cnsty", "interim",
     ["cal_dt", "gcif", "acct_num"]),
    (4, "PKG_ENT_YR_REV_ACCT_MTRC", "my_eprd_tb_fcc_cdd", "ent_yr_rev_acct_mtrc", "interim",
     ["cal_dt", "gcif", "acct_num"]),
    (4, "PKG_ENT_YR_REV_CNTPTY_CR_RNK", "my_eprd_tb_fcc_cdd", "ent_yr_rev_cntpty_cr_rnk", "interim",
     ["cal_dt", "gcif", "acct_num"]),
    (4, "PKG_ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLVL", "my_eprd_tb_fcc_cdd", "ent_yr_rev_cntpty_txn_sum_custlvl", "interim",
     ["cal_dt", "gcif", "ucif", "cntpty"]),
    # Level 5
    (5, "PKG_ENT_ACCT_RISK_PRFL", "my_eprd_tb_fcc_cdd", "ent_acct_risk_prfl", "interim",
     ["cal_dt", "gcif", "ucif", "acct_num"]),
    (5, "PKG_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLVL", "my_eprd_tb_fcc_cdd", "ent_yr_rev_cntpty_cr_rnk_custlvl", "interim",
     ["cal_dt", "gcif", "ucif"]),
    (5, "PKG_ENT_YR_REV_CUST_MTRC", "my_eprd_tb_fcc_cdd", "ent_yr_rev_cust_mtrc", "interim",
     ["cal_dt", "gcif", "ucif"]),
    # Level 6
    (6, "PKG_ENT_CUST_RISK_PRFL", "my_eprd_tb_fcc_cdd", "ent_cust_risk_prfl", "interim",
     ["cal_dt", "gcif", "ucif", "wrkf_id"]),
    # Level 7
    (7, "PKG_AAR_CUST_REVIEW_SUMMARY", "my_eprd_tb_fcc_cdd", "aar_cust_review_summary", "final",
     ["wrkf_id", "ucif"]),
    (7, "PKG_AAR_ENT_CUST_PRFL", "my_eprd_tb_fcc_cdd", "aar_ent_cust_prfl", "final",
     ["wrkf_id", "ucif", "gcif"]),
]

GET_OBJ_RE = re.compile(
    r'getObjectName\(\s*"L"\s*,\s*"([^"]+)"\s*,\s*"BDC_Hive\.([^"]+)"\s*,\s*"D"\s*,\s*"HIVE"\s*\)',
    re.IGNORECASE,
)

INSERT_HEADER_RE = re.compile(
    r'^\s*INSERT\s+OVERWRITE\s+TABLE\s+[^\r\n]+PARTITION\s*\([^\)]*\)\s*(?:--[^\r\n]*)?\r?\n',
    re.IGNORECASE,
)


def view_name(schema, table):
    return "{0}__{1}".format(schema.lower(), table.lower())


def load_config(config_path):
    with open(config_path, "r", encoding="utf-8") as fh:
        cfg = json.load(fh)
    base_dir = os.path.dirname(os.path.abspath(config_path))
    cfg["_base_dir"] = base_dir
    cfg["_data_dir"] = os.path.normpath(os.path.join(base_dir, cfg["data_dir"]))
    cfg["_pyspark_root"] = os.path.normpath(os.path.join(base_dir, cfg["pyspark_root"]))
    return cfg


def build_format_namespace(variables_dict):
    """Build nested SimpleNamespace matching production utils.process_variables()."""
    grouped = {}
    flat = {}
    for key, val in variables_dict.items():
        if "." in key:
            ns_name, attr = key.split(".", 1)
            if ns_name not in grouped:
                grouped[ns_name] = {}
            grouped[ns_name][attr] = val
        else:
            flat[key] = val
    for ns_name, attrs in grouped.items():
        flat[ns_name] = SimpleNamespace(**attrs)
    return flat


def resolve_input_path(data_dir, schema, table, schema_aliases):
    """Locate data/inputs/<schema>/<table>.parquet (file or directory), checking aliases."""
    inputs_root = os.path.join(data_dir, "inputs")
    candidate_schemas = schema_aliases.get(schema, [schema])
    for cand_schema in candidate_schemas:
        # Support exact case and lowercase/uppercase table filenames
        for cand_name in (
            "{0}.parquet".format(table),
            "{0}.parquet".format(table.upper()),
            table,
        ):
            p = os.path.join(inputs_root, cand_schema, cand_name)
            if os.path.exists(p):
                return p
    return None


def resolve_output_path(data_dir, tier, schema, table):
    return os.path.join(data_dir, tier, schema, "{0}.parquet".format(table))


def init_folders(cfg):
    data_dir = cfg["_data_dir"]
    schemas = sorted(set(s for s, _ in EXPECTED_PHYSICAL_SOURCES))
    for s in schemas:
        d = os.path.join(data_dir, "inputs", s)
        if not os.path.exists(d):
            os.makedirs(d)
    for sub in (
        os.path.join("interim", "my_eprd_tb_fcc_cdd"),
        os.path.join("final", "my_eprd_tb_fcc_cdd"),
        "dataiku_baseline",
        "_compiled_sql",
    ):
        d = os.path.join(data_dir, sub)
        if not os.path.exists(d):
            os.makedirs(d)

    print("Initialized local test directory layout under: {0}".format(data_dir))
    print("\nPlace your 33 extracted input Parquet datasets at:")
    for schema, table in EXPECTED_PHYSICAL_SOURCES:
        rel = os.path.join("inputs", schema, "{0}.parquet".format(table))
        print("  - {0}".format(os.path.join(data_dir, rel)))
    print("\nOptional: place Dataiku baseline Parquet/CSV exports for comparison in:")
    print("  - {0}".format(os.path.join(data_dir, "dataiku_baseline")))


def check_inputs(cfg):
    data_dir = cfg["_data_dir"]
    aliases = cfg.get("schema_aliases", {})
    found = []
    missing = []
    for schema, table in EXPECTED_PHYSICAL_SOURCES:
        p = resolve_input_path(data_dir, schema, table, aliases)
        if p:
            found.append((schema, table, p))
        else:
            missing.append((schema, table))

    print("Input Preflight Check ({0}/{1} found):".format(len(found), len(EXPECTED_PHYSICAL_SOURCES)))
    for schema, table, p in found:
        print("  [OK]      {0}.{1} -> {2}".format(schema, table, p))
    for schema, table in missing:
        expected = os.path.join(data_dir, "inputs", schema, "{0}.parquet".format(table))
        print("  [MISSING] {0}.{1} (expected: {2})".format(schema, table, expected))
    return found, missing


def read_load_sql_path(pyspark_root, pkg_name):
    json_path = os.path.join(pyspark_root, pkg_name, "pyspark", "{0}.json".format(pkg_name))
    with open(json_path, "r", encoding="utf-8") as fh:
        steps = json.load(fh)
    for k, v in steps.items():
        if k.startswith("Load_") or "_Load_" in v:
            return os.path.join(pyspark_root, pkg_name, "query", v)
    raise RuntimeError("Could not find Load_*.sql in {0}".format(json_path))


def compile_sql(raw_sql, fmt_ns, extra_wrtup_where="", pkg_name=""):
    """Substitute variables, rewrite getObjectName() to temp views, and strip INSERT OVERWRITE."""
    # Step 1: exact production .format() variable substitution
    sql = raw_sql.format(**fmt_ns)

    # Step 2: rewrite getObjectName("L","tbl","BDC_Hive.schema","D","HIVE") -> schema__tbl
    def _repl(match):
        tbl = match.group(1)
        schema = match.group(2)
        return view_name(schema, tbl)

    sql = GET_OBJ_RE.sub(_repl, sql)

    # Step 3: strip INSERT OVERWRITE TABLE ... PARTITION (...) header
    m = INSERT_HEADER_RE.search(sql)
    if not m:
        raise RuntimeError(
            "Expected INSERT OVERWRITE TABLE ... PARTITION (...) header in {0}".format(pkg_name)
        )
    select_sql = sql[m.end():].strip()

    # Optional entity discriminator filter on shared s943015_aar_ref_writeup
    if extra_wrtup_where and pkg_name == "PKG_AAR_CUST_REVIEW_SUMMARY":
        target_clause = "AND cat IN ('DM', 'BR', 'WL', 'OOS')"
        if target_clause in select_sql:
            select_sql = select_sql.replace(
                target_clause,
                "{0}\n      AND ({1})".format(target_clause, extra_wrtup_where),
                1,
            )

    # Remove trailing semicolon for Spark 2.4 spark.sql()
    select_sql = select_sql.rstrip()
    if select_sql.endswith(";"):
        select_sql = select_sql[:-1].rstrip()

    return select_sql


def create_spark_session(cfg):
    from pyspark.sql import SparkSession

    scfg = cfg.get("spark_config", {})
    warehouse_dir = os.path.join(cfg["_data_dir"], "_spark_warehouse")
    metastore_dir = os.path.join(cfg["_data_dir"], "_spark_metastore")
    if not os.path.exists(warehouse_dir):
        os.makedirs(warehouse_dir)

    builder = (
        SparkSession.builder
        .appName("AAR_Entities_Local_Test")
        .master(scfg.get("master", "local[*]"))
        .config("spark.driver.memory", scfg.get("driver_memory", "4g"))
        .config("spark.sql.shuffle.partitions", str(scfg.get("shuffle_partitions", 4)))
        .config("spark.sql.warehouse.dir", warehouse_dir)
        .config(
            "javax.jdo.option.ConnectionURL",
            "jdbc:derby:;databaseName={0};create=true".format(
                metastore_dir.replace("\\", "/")
            ),
        )
        .config("spark.sql.parquet.writeLegacyFormat", "false")
        .config("spark.ui.enabled", "false")
    )

    if scfg.get("enable_hive_support", True):
        builder = builder.enableHiveSupport()

    spark = builder.getOrCreate()
    spark.sparkContext.setLogLevel("WARN")
    return spark


def run_pk_check(df, pk_cols):
    """Return (row_count, distinct_pk_count, dup_count, missing_pk_cols)."""
    col_map = dict((c.lower(), c) for c in df.columns)
    missing = [c for c in pk_cols if c.lower() not in col_map]
    total = df.count()
    if missing or total == 0:
        return total, total, 0, missing
    resolved = [col_map[c.lower()] for c in pk_cols]
    distinct_cnt = df.select(*resolved).distinct().count()
    return total, distinct_cnt, total - distinct_cnt, []


def main():
    parser = argparse.ArgumentParser(description="Run AAR Entities PySpark 2.4.8 pipeline locally on Parquet.")
    parser.add_argument("--config", default=os.path.join(os.path.dirname(os.path.abspath(__file__)), "test_params.json"))
    parser.add_argument("--init-folders", action="store_true", help="Create data/ folder tree and print expected 33 inputs.")
    parser.add_argument("--check-inputs", action="store_true", help="Verify all 33 input Parquet datasets exist.")
    parser.add_argument("--dry-run", action="store_true", help="Compile all 27 SQL files without starting Spark.")
    parser.add_argument("--start-from", default=None, help="Resume DAG execution starting at this PKG name.")
    parser.add_argument("--only", default=None, help="Execute only a single PKG name (loads upstream Parquets from disk).")
    parser.add_argument("--skip-pk-check", action="store_true", help="Skip inline PK uniqueness checks.")
    args = parser.parse_args()

    cfg = load_config(args.config)

    if args.init_folders:
        init_folders(cfg)
        return 0

    if args.check_inputs:
        _, missing = check_inputs(cfg)
        return 1 if missing else 0

    data_dir = cfg["_data_dir"]
    pyspark_root = cfg["_pyspark_root"]
    compiled_dir = os.path.join(data_dir, "_compiled_sql")
    if not os.path.exists(compiled_dir):
        os.makedirs(compiled_dir)

    fmt_ns = build_format_namespace(cfg["variables"])
    extra_wrtup = cfg.get("optional_filters", {}).get("wrtup_ref_extra_where", "").strip()

    # Determine which packages to execute
    pkg_names = [row[1] for row in PIPELINE_DAG]
    if args.only:
        if args.only not in pkg_names:
            print("ERROR: Unknown package '{0}'".format(args.only))
            return 1
        target_pkgs = set([args.only])
    elif args.start_from:
        if args.start_from not in pkg_names:
            print("ERROR: Unknown package '{0}'".format(args.start_from))
            return 1
        start_idx = pkg_names.index(args.start_from)
        target_pkgs = set(pkg_names[start_idx:])
    else:
        target_pkgs = set(pkg_names)

    # Dry-run mode: compile all selected SQLs and check inputs without Spark
    if args.dry_run:
        print("=== DRY RUN: Compiling SQL for {0} package(s) ===".format(len(target_pkgs)))
        for level, pkg, schema, tbl, tier, _ in PIPELINE_DAG:
            if pkg not in target_pkgs:
                continue
            sql_path = read_load_sql_path(pyspark_root, pkg)
            with open(sql_path, "r", encoding="utf-8") as fh:
                raw_sql = fh.read()
            compiled = compile_sql(raw_sql, fmt_ns, extra_wrtup, pkg)
            out_sql = os.path.join(compiled_dir, "{0}.sql".format(pkg))
            with open(out_sql, "w", encoding="utf-8") as fh:
                fh.write(compiled + "\n")
            print("  [L{0}] Compiled {1} -> {2} ({3} chars)".format(level, pkg, out_sql, len(compiled)))
        check_inputs(cfg)
        return 0

    # Preflight check inputs
    found, missing = check_inputs(cfg)
    if missing:
        print("\nERROR: {0} required input Parquet file(s) missing. Aborting before Spark launch.".format(len(missing)))
        print("Tip: Run `python run_local_pipeline.py --init-folders` to create the expected directory tree.")
        return 1

    print("\nStarting local PySpark session (Spark 2.4.8 / Python {0})...".format(sys.version.split()[0]))
    spark = create_spark_session(cfg)
    print("Spark version: {0}".format(spark.version))

    run_records = []
    coalesce_n = cfg.get("spark_config", {}).get("coalesce_output_files", 1)

    try:
        # 1. Register all 33 physical input Parquet datasets
        print("\nRegistering {0} physical input datasets...".format(len(found)))
        for schema, table, path in found:
            vname = view_name(schema, table)
            df_in = spark.read.parquet(path)
            df_in.createOrReplaceTempView(vname)
            print("  Registered {0} ({1} cols) <- {2}".format(vname, len(df_in.columns), path))

        # 2. Pre-register any already-materialized upstream outputs when using --start-from / --only
        if args.start_from or args.only:
            print("\nPre-loading existing upstream outputs from disk...")
            for level, pkg, schema, tbl, tier, _ in PIPELINE_DAG:
                if pkg in target_pkgs:
                    continue
                out_path = resolve_output_path(data_dir, tier, schema, tbl)
                if os.path.exists(out_path):
                    vname = view_name(schema, tbl)
                    spark.read.parquet(out_path).createOrReplaceTempView(vname)
                    print("  Loaded existing {0} <- {1}".format(vname, out_path))

        # 3. Execute DAG in topological order
        print("\n=== Executing {0} PySpark Package(s) ===".format(len(target_pkgs)))
        for level, pkg, schema, tbl, tier, pk_cols in PIPELINE_DAG:
            if pkg not in target_pkgs:
                continue

            t0 = time.time()
            sql_path = read_load_sql_path(pyspark_root, pkg)
            with open(sql_path, "r", encoding="utf-8") as fh:
                raw_sql = fh.read()
            compiled = compile_sql(raw_sql, fmt_ns, extra_wrtup, pkg)

            # Persist compiled SQL for easy inspection/debugging
            with open(os.path.join(compiled_dir, "{0}.sql".format(pkg)), "w", encoding="utf-8") as fh:
                fh.write(compiled + "\n")

            out_path = resolve_output_path(data_dir, tier, schema, tbl)
            out_parent = os.path.dirname(out_path)
            if not os.path.exists(out_parent):
                os.makedirs(out_parent)

            print("\n[L{0}] Running {1} -> {2}/{3}/{4}.parquet".format(level, pkg, tier, schema, tbl))
            try:
                df_out = spark.sql(compiled)
                if coalesce_n and int(coalesce_n) > 0:
                    df_out = df_out.coalesce(int(coalesce_n))
                df_out.write.mode("overwrite").parquet(out_path)

                # Re-read from Parquet so downstream steps see exact serialized schema/types
                df_written = spark.read.parquet(out_path)
                df_written.createOrReplaceTempView(view_name(schema, tbl))

                if args.skip_pk_check:
                    row_cnt = df_written.count()
                    dist_cnt, dup_cnt, missing_pk = row_cnt, 0, []
                else:
                    row_cnt, dist_cnt, dup_cnt, missing_pk = run_pk_check(df_written, pk_cols)

                elapsed = round(time.time() - t0, 2)
                status = "OK" if (dup_cnt == 0 and not missing_pk) else "WARN_PK"
                print(
                    "  [{0}] rows={1} | distinct_pk={2} | pk_dups={3} | cols={4} | {5}s".format(
                        status, row_cnt, dist_cnt, dup_cnt, len(df_written.columns), elapsed
                    )
                )
                if missing_pk:
                    print("  WARNING: PK columns missing from output: {0}".format(missing_pk))

                run_records.append({
                    "level": level,
                    "package": pkg,
                    "tier": tier,
                    "target": "{0}.{1}".format(schema, tbl),
                    "output_path": out_path,
                    "status": status,
                    "row_count": row_cnt,
                    "distinct_pk": dist_cnt,
                    "pk_duplicates": dup_cnt,
                    "missing_pk_cols": ",".join(missing_pk),
                    "column_count": len(df_written.columns),
                    "elapsed_sec": elapsed,
                })
            except Exception as exc:
                elapsed = round(time.time() - t0, 2)
                fail_sql = os.path.join(compiled_dir, "{0}_FAILED.sql".format(pkg))
                with open(fail_sql, "w", encoding="utf-8") as fh:
                    fh.write(compiled + "\n")
                print("  [FAILED] {0} after {1}s: {2}".format(pkg, elapsed, exc))
                print("  Inspect failing SQL at: {0}".format(fail_sql))
                run_records.append({
                    "level": level,
                    "package": pkg,
                    "tier": tier,
                    "target": "{0}.{1}".format(schema, tbl),
                    "output_path": out_path,
                    "status": "FAILED",
                    "row_count": -1,
                    "distinct_pk": -1,
                    "pk_duplicates": -1,
                    "missing_pk_cols": str(exc)[:300],
                    "column_count": -1,
                    "elapsed_sec": elapsed,
                })
                raise
    finally:
        # Persist run summary
        if run_records:
            json_out = os.path.join(data_dir, "run_summary.json")
            csv_out = os.path.join(data_dir, "run_summary.csv")
            with open(json_out, "w", encoding="utf-8") as fh:
                json.dump(run_records, fh, indent=2)
            fieldnames = list(run_records[0].keys())
            with open(csv_out, "w", encoding="utf-8", newline="") as fh:
                writer = csv.DictWriter(fh, fieldnames=fieldnames)
                writer.writeheader()
                for rec in run_records:
                    writer.writerow(rec)
            print("\nRun summary saved to:\n  - {0}\n  - {1}".format(json_out, csv_out))
        spark.stop()

    print("\nPipeline completed successfully.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
