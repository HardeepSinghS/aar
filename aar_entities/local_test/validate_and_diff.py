#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
4-Tier SQL Correctness Validator & Dataiku Reconciliation Tool (Python 3.7.9).

Reads PySpark outputs from:
  - data/interim/my_eprd_tb_fcc_cdd/*.parquet
  - data/final/my_eprd_tb_fcc_cdd/*.parquet
and optionally compares against Dataiku baseline Parquet/CSV exports placed in:
  - data/dataiku_baseline/

Generates a multi-sheet Excel reconciliation workbook at:
  - data/validation_report.xlsx

Usage:
  python validate_and_diff.py
  python validate_and_diff.py --config test_params.json --tolerance 0.01
"""

from __future__ import print_function

import argparse
import os
import re
import sys

import pandas as pd

# Reuse exact DAG & config loader from run_local_pipeline.py
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
if SCRIPT_DIR not in sys.path:
    sys.path.insert(0, SCRIPT_DIR)

from run_local_pipeline import PIPELINE_DAG, load_config, resolve_output_path


# ---------------------------------------------------------------------------
# Bucket A classification: known intentional fixes in aar_entities_pyspark vs
# curated Dataiku (from AAR_Entities_Codebase_Comparison.md).
# Any rule NOT listed here is tagged BUCKET_B_INVESTIGATE when diffs occur.
# ---------------------------------------------------------------------------
EXPECTED_DATAIKU_FIX_REASONS = {
    "fl_1_abnml_dep": "BUCKET_A_EXPECTED_FIX: Dataiku BR1 had dead self-division (CR/CR > 2) & dropped redw_ast",
    "fl_busn_rule_acct_1_yes": "BUCKET_A_EXPECTED_FIX: Dataiku BR1 had dead self-division (CR/CR > 2) & dropped redw_ast",
    "fl_2_suspc_cntpty": "BUCKET_A_EXPECTED_FIX: Dataiku BR2 lacked cust_mo_snap me_dt dedup & COLLECT_SET, and partitioned RNK by ucif",
    "fl_2_suspc_cntpty_custlvl": "BUCKET_A_EXPECTED_FIX: Dataiku BR2 lacked cust_mo_snap me_dt dedup & COLLECT_SET",
    "fl_busn_rule_acct_2_yes": "BUCKET_A_EXPECTED_FIX: Dataiku BR2 lacked cust_mo_snap me_dt dedup, COLLECT_SET & acct_num partition",
    "fl_3_illegal_gmbl": "BUCKET_A_EXPECTED_FIX: PySpark uses production >= 10 threshold & filtered gambling keyword extraction",
    "fl_3_ilgl_gmbl_custlvl": "BUCKET_A_EXPECTED_FIX: Dataiku split CA/SA via GROUP BY chnl, omitted PVLT/SOLE/PTNR & excluded from n_casa_rf",
    "fl_busn_rule_acct_3_yes": "BUCKET_A_EXPECTED_FIX: PySpark uses production >= 10 threshold (Dataiku > 10)",
    "fl_4_outdated_info": "BUCKET_A_EXPECTED_FIX: PySpark matches both STRICKING OFF and STRIKING OFF",
    "fl_5_abnml_frgn_dep": "BUCKET_A_EXPECTED_FIX: PySpark restores TRADE FINANCE/EXPORT/IMPORT exclusions & AST > 0 guard",
    "fl_busn_rule_acct_5_profit_yes": "BUCKET_A_EXPECTED_FIX: PySpark restores TRADE FINANCE/EXPORT/IMPORT exclusions & AST > 0 guard",
    "fl_busn_rule_acct_5_nonprofit_yes": "BUCKET_A_EXPECTED_FIX: PySpark restores TRADE FINANCE/EXPORT/IMPORT exclusions & AST > 0 guard",
    "fl_6_passthrough_lowadb": "BUCKET_A_EXPECTED_FIX: PySpark uses production channel-split CA(13)/SA(8) cats, unrounded > 0.95 & non-NULL ADB",
    "fl_busn_rule_acct_6_yes": "BUCKET_A_EXPECTED_FIX: PySpark uses production channel-split CA(13)/SA(8) cats, unrounded > 0.95 & non-NULL ADB",
    "fl_7_single_cp_abnml_inflw_outflw": "BUCKET_A_EXPECTED_FIX: Dataiku compared debit COUNT to RM 100k, missed single_cp OR logic & NULL paidup guard",
    "fl_7_single_cp_abnml_inflw_outflw_custlvl": "BUCKET_A_EXPECTED_FIX: Dataiku cust BR7 omitted single_cp_ind = 1 & NULL paidup guard",
    "fl_busn_rule_acct_7_yes": "BUCKET_A_EXPECTED_FIX: Dataiku compared debit COUNT to RM 100k & NULL paidup false-positive",
    "fl_8_new_incorp_abnml_dep": "BUCKET_A_EXPECTED_FIX: PySpark adds txn_dt >= acct_opnd_dt lower bound & COALESCE(sum, 0)",
    "fl_busn_rule_acct_8_yes": "BUCKET_A_EXPECTED_FIX: PySpark adds txn_dt >= acct_opnd_dt lower bound & COALESCE(sum, 0)",
    "fl_9_abnml_cash_dep": "BUCKET_A_EXPECTED_FIX: PySpark adds COALESCE(v_industry_desc, '') avoiding NULL flag leak",
    "fl_busn_rule_acct_9_yes": "BUCKET_A_EXPECTED_FIX: PySpark adds COALESCE(v_industry_desc, '') avoiding NULL flag leak",
    "fl_10_passthrough_cash_wdrw": "BUCKET_A_EXPECTED_FIX: PySpark fixes escaped \\(DEBIT\\) regex, >= 0.9 unrounded & util_dr_ind cntpty check",
    "fl_busn_rule_acct_10_yes": "BUCKET_A_EXPECTED_FIX: PySpark fixes escaped \\(DEBIT\\) regex, >= 0.9 unrounded & util_dr_ind cntpty check",
    "fl_oos_suspc_ln_hp": "BUCKET_A_EXPECTED_FIX: PySpark uses production cdd_mo_acct_bal/lmt, non-NULL guard, < 730d & <= 0.5",
    "fl_oos_suspc_ln_hp_yes": "BUCKET_A_EXPECTED_FIX: PySpark uses production cdd_mo_acct_bal/lmt, non-NULL guard, < 730d & <= 0.5",
    "fl_oos_suspc_cr_ch_crd": "BUCKET_A_EXPECTED_FIX: Dataiku dropped Charge Cards & joined on I_CARDHOLDER instead of i_gcif",
    "fl_oos_suspc_cr_ch_crd_yes": "BUCKET_A_EXPECTED_FIX: Dataiku dropped Charge Cards & joined on I_CARDHOLDER instead of i_gcif",
    "fl_whitelst_1_no_txn_acct": "BUCKET_A_EXPECTED_FIX: Dataiku WL1 used AND instead of OR causing NULLs on one-sided accounts",
    "fl_whitelst_2_min_txn_acct": "BUCKET_A_EXPECTED_FIX: Dataiku WL2 used AND instead of OR and overlapped 0-txn accounts",
    "fl_whitelst_3_bank_init_txn_acct": "BUCKET_A_EXPECTED_FIX: PySpark checks non-bank txn COUNT = 0 (Dataiku checked amount)",
    "fl_whitelst_4_cnsty_acct": "BUCKET_A_EXPECTED_FIX: Dataiku commented out WL4 at account level & copy-pasted WL3 at customer level",
    "fl_whitelst_4_cnsty": "BUCKET_A_EXPECTED_FIX: Dataiku copy-pasted WL3 into WL4 at customer level",
    "final_casa_whitelist_ind": "BUCKET_A_EXPECTED_FIX: Driven by WL1-WL4 fixes & n_casa_accts > 0 guard",
    "fl_final_casa_whitelist": "BUCKET_A_EXPECTED_FIX: Driven by WL1-WL4 fixes & n_casa_accts > 0 guard",
}

PLACEHOLDER_RE = re.compile(r"<<[^>]+>>")


def read_dataset(path):
    """Read either a Parquet file/directory or a CSV file into a pandas DataFrame with lowercase columns."""
    if os.path.isdir(path) or path.lower().endswith(".parquet"):
        df = pd.read_parquet(path)
    elif path.lower().endswith(".csv"):
        df = pd.read_csv(path, dtype=str)
    else:
        raise ValueError("Unsupported file format: {0}".format(path))
    df.columns = [str(c).strip().lower() for c in df.columns]
    return df


def find_baseline_file(baseline_dir, table_name):
    """Locate matching Dataiku baseline export (parquet or csv) in data/dataiku_baseline/."""
    if not os.path.isdir(baseline_dir):
        return None
    target_lower = table_name.lower()
    # Also accept legacy Dataiku naming aliases (e.g. without ENT_ prefix on cust_prfl / cust_acct_rel)
    candidates = [target_lower]
    if target_lower.startswith("ent_"):
        candidates.append(target_lower[4:])
    if target_lower == "ent_mo_suspc_cc_ases":
        candidates.append("ent_mo_suspc_card_ases")
    if target_lower == "ent_mo_dom_txn_sum":
        candidates.append("ent_mo_domestic_txn_sum")
    if target_lower == "ent_mo_dom_cnsty":
        candidates.append("ent_mo_domestic_cnsty")
    if target_lower == "ent_yr_dom_cnsty":
        candidates.append("ent_yr_domestic_cnsty")
    if target_lower == "ent_yr_rev_cntpty_txn_sum_custlvl":
        candidates.append("ent_yr_rev_cntpty_txn_sum_custlevel")
    if target_lower == "ent_yr_rev_cntpty_cr_rnk_custlvl":
        candidates.append("ent_yr_rev_cntpty_cr_rnk_custlevel")
    if target_lower == "aar_ent_cust_prfl":
        candidates.append("aar_ent_cust_profile")

    entries = os.listdir(baseline_dir)
    for cand in candidates:
        for entry in entries:
            el = entry.lower()
            if el in (cand, "{0}.parquet".format(cand), "{0}.csv".format(cand)):
                return os.path.join(baseline_dir, entry)
    return None


def norm_key_series(series):
    """Normalize join keys (strip whitespace and trailing .0 from numeric strings)."""
    return (
        series.astype(str)
        .str.strip()
        .str.replace(r"\.0$", "", regex=True)
        .str.lstrip("0")
        .replace("", "0")
    )


def tier1_health_checks(data_dir):
    """Tier 1: Check all 27 Parquet outputs for existence, row counts, and PK uniqueness."""
    health_rows = []
    loaded = {}

    for level, pkg, schema, tbl, tier, pk_cols in PIPELINE_DAG:
        out_path = resolve_output_path(data_dir, tier, schema, tbl)
        if not os.path.exists(out_path):
            health_rows.append({
                "level": level,
                "package": pkg,
                "tier": tier,
                "table": tbl,
                "status": "MISSING",
                "row_count": 0,
                "column_count": 0,
                "pk_cols": ", ".join(pk_cols),
                "pk_duplicates": None,
                "distinct_ucifs": None,
                "notes": "Output Parquet not found",
            })
            continue

        df = read_dataset(out_path)
        loaded[tbl] = df
        row_cnt = len(df)
        missing_pk = [c for c in pk_cols if c not in df.columns]
        if missing_pk:
            dup_cnt = None
            status = "FAIL_MISSING_PK"
            note = "Missing PK cols: {0}".format(", ".join(missing_pk))
        elif row_cnt == 0:
            dup_cnt = 0
            status = "WARN_EMPTY"
            note = "0 rows produced"
        else:
            # Convert unhashable types (if any) to string before duplicated()
            pk_df = df[pk_cols].astype(str)
            dup_cnt = int(pk_df.duplicated().sum())
            status = "PASS" if dup_cnt == 0 else "FAIL_PK_DUPS"
            note = "" if dup_cnt == 0 else "{0} duplicate PK rows".format(dup_cnt)

        dist_ucif = None
        if "ucif" in df.columns and row_cnt > 0:
            dist_ucif = int(norm_key_series(df["ucif"]).nunique())

        health_rows.append({
            "level": level,
            "package": pkg,
            "tier": tier,
            "table": tbl,
            "status": status,
            "row_count": row_cnt,
            "column_count": len(df.columns),
            "pk_cols": ", ".join(pk_cols),
            "pk_duplicates": dup_cnt,
            "distinct_ucifs": dist_ucif,
            "notes": note,
        })

    return pd.DataFrame(health_rows), loaded


def tier1_population_and_template_checks(loaded):
    """Check 200-UCIF conservation, NULL fnl_sts/cncld, and unreplaced <<...>> template tokens."""
    pop_rows = []
    token_rows = []

    def _ucif_set(tbl_name):
        if tbl_name not in loaded or "ucif" not in loaded[tbl_name].columns:
            return set()
        return set(norm_key_series(loaded[tbl_name]["ucif"]).dropna().tolist())

    base_ucifs = _ucif_set("ent_cust_prfl_dly_snap")
    pop_rows.append({
        "check": "Base entity cohort (ent_cust_prfl_dly_snap)",
        "value": len(base_ucifs),
        "status": "PASS" if len(base_ucifs) > 0 else "FAIL",
        "details": "Distinct UCIFs entering pipeline",
    })

    for downstream in ("ent_cust_risk_prfl", "aar_ent_cust_prfl", "aar_cust_review_summary"):
        ds_ucifs = _ucif_set(downstream)
        dropped = sorted(base_ucifs - ds_ucifs)
        extra = sorted(ds_ucifs - base_ucifs)
        pop_rows.append({
            "check": "UCIF conservation -> {0}".format(downstream),
            "value": len(ds_ucifs),
            "status": "PASS" if (not dropped and not extra and len(base_ucifs) > 0) else "FAIL",
            "details": "dropped={0} {1}; extra={2}".format(len(dropped), dropped[:5], len(extra)),
        })

    # Check AAR_CUST_REVIEW_SUMMARY NULLs & unreplaced <<...>> placeholders
    if "aar_cust_review_summary" in loaded:
        rev = loaded["aar_cust_review_summary"]
        for col in ("cncld", "fnl_sts"):
            if col in rev.columns:
                null_cnt = int(rev[col].isna().sum() + (rev[col].astype(str).str.strip() == "").sum())
                pop_rows.append({
                    "check": "aar_cust_review_summary.{0} non-null".format(col),
                    "value": null_cnt,
                    "status": "PASS" if null_cnt == 0 else "FAIL",
                    "details": "{0} NULL/blank rows out of {1}".format(null_cnt, len(rev)),
                })

        if "fnl_sts" in rev.columns:
            dist = rev["fnl_sts"].fillna("<NULL>").value_counts().to_dict()
            pop_rows.append({
                "check": "aar_cust_review_summary.fnl_sts distribution",
                "value": len(rev),
                "status": "INFO",
                "details": str(dist),
            })

        for text_col in ("ta_comt_cmbn", "fl_writeup", "cust_info"):
            if text_col not in rev.columns:
                continue
            for _, r in rev.iterrows():
                txt = "" if pd.isna(r[text_col]) else str(r[text_col])
                found_tokens = PLACEHOLDER_RE.findall(txt)
                if found_tokens:
                    token_rows.append({
                        "ucif": r.get("ucif", ""),
                        "wrkf_id": r.get("wrkf_id", ""),
                        "column": text_col,
                        "unreplaced_tokens": ", ".join(sorted(set(found_tokens))),
                        "snippet": txt[:250],
                    })

        pop_rows.append({
            "check": "Zero unreplaced <<...>> tokens in narrative columns",
            "value": len(token_rows),
            "status": "PASS" if len(token_rows) == 0 else "FAIL",
            "details": "{0} row/column hits with unreplaced <<param>> placeholders".format(len(token_rows)),
        })

    # Check NULL flags on active CASA accounts in ent_acct_risk_prfl
    if "ent_acct_risk_prfl" in loaded:
        ar = loaded["ent_acct_risk_prfl"]
        if "prod_hldng_type" in ar.columns:
            casa = ar[ar["prod_hldng_type"].astype(str).str.upper() == "CASA"]
            wl_cols = [c for c in casa.columns if c.startswith("fl_whitelst_")]
            wl_nulls = dict((c, int(casa[c].isna().sum())) for c in wl_cols if int(casa[c].isna().sum()) > 0)
            pop_rows.append({
                "check": "Active CASA WL1-WL4 flags non-null (ent_acct_risk_prfl)",
                "value": sum(wl_nulls.values()),
                "status": "PASS" if not wl_nulls else "FAIL",
                "details": "CASA rows={0}; null_counts={1}".format(len(casa), wl_nulls),
            })

    return pd.DataFrame(pop_rows), pd.DataFrame(token_rows)


def tier2_rule_confusion_matrix(loaded, baseline_dir):
    """Compare binary rule flags (BR1-BR10, OOS, WL1-WL4) between PySpark and Dataiku."""
    rows = []

    for tbl_name, key_cols in (
        ("ent_acct_risk_prfl", ["gcif", "acct_num"]),
        ("ent_cust_risk_prfl", ["gcif", "ucif"]),
    ):
        if tbl_name not in loaded:
            continue
        df_py = loaded[tbl_name].copy()
        flag_cols = [
            c for c in df_py.columns
            if (
                c.startswith("fl_busn_rule_")
                or c.startswith("fl_whitelst_")
                or c.startswith("fl_oos_")
                or re.match(r"^fl_(1|2|3|4|5|6|7|8|9|10)_", c)
                or c in ("final_casa_whitelist_ind", "fl_final_casa_whitelist")
            )
            and not c.endswith("_list")
            and not c.endswith("_amt")
            and not c.endswith("_cnt")
            and not c.endswith("_ratio")
            and not c.endswith("_perc")
            and not c.endswith("_threshold")
            and not c.endswith("_adb")
            and not c.endswith("_dt")
            and not c.endswith("_hit")
            and not c.endswith("_lmt")
        ]

        base_path = find_baseline_file(baseline_dir, tbl_name)
        df_dk = read_dataset(base_path) if base_path else None

        if df_dk is not None and all(k in df_dk.columns for k in key_cols):
            for k in key_cols:
                df_py["_k_" + k] = norm_key_series(df_py[k])
                df_dk["_k_" + k] = norm_key_series(df_dk[k])
            mkeys = ["_k_" + k for k in key_cols]
            merged = pd.merge(
                df_py[mkeys + flag_cols],
                df_dk[mkeys + [c for c in flag_cols if c in df_dk.columns]],
                on=mkeys,
                how="inner",
                suffixes=("_py", "_dk"),
            )
        else:
            merged = None

        for col in flag_cols:
            py_s = pd.to_numeric(df_py[col], errors="coerce")
            py_hits = int((py_s == 1).sum())
            py_nulls = int(py_s.isna().sum())

            if merged is not None and (col + "_dk") in merged.columns:
                a = pd.to_numeric(merged[col + "_py"], errors="coerce").fillna(-1).astype(int)
                b = pd.to_numeric(merged[col + "_dk"], errors="coerce").fillna(-1).astype(int)
                both_1 = int(((a == 1) & (b == 1)).sum())
                py_only_1 = int(((a == 1) & (b != 1)).sum())
                dk_only_1 = int(((a != 1) & (b == 1)).sum())
                both_0 = int(((a == 0) & (b == 0)).sum())
                total_m = len(merged)
                exact_match = int((a == b).sum())
                match_pct = round(100.0 * exact_match / total_m, 2) if total_m else 100.0
                if py_only_1 == 0 and dk_only_1 == 0:
                    bucket = "EXACT_MATCH"
                else:
                    bucket = EXPECTED_DATAIKU_FIX_REASONS.get(
                        col, "BUCKET_B_INVESTIGATE: Unexpected delta vs Dataiku"
                    )
            else:
                both_1 = py_only_1 = dk_only_1 = both_0 = None
                match_pct = None
                bucket = "NO_DATAIKU_BASELINE" if df_dk is None else "COL_NOT_IN_DATAIKU"

            rows.append({
                "table": tbl_name,
                "flag_column": col,
                "pyspark_hits_1": py_hits,
                "pyspark_nulls": py_nulls,
                "both_1": both_1,
                "pyspark_only_1": py_only_1,
                "dataiku_only_1": dk_only_1,
                "both_0": both_0,
                "match_pct": match_pct,
                "classification": bucket,
            })

    return pd.DataFrame(rows)


def tier2_numeric_checkpoint_diffs(loaded, baseline_dir, tol):
    """Compare numeric metric columns on key intermediate & presentation tables vs Dataiku."""
    checkpoints = [
        ("ent_cust_prfl_dly_snap", ["gcif", "ucif"]),
        ("ent_cust_acct_rel_dly_snap", ["gcif", "acct_num"]),
        ("ent_yr_rev_acct_mtrc", ["gcif", "acct_num"]),
        ("ent_yr_rev_cust_mtrc", ["gcif", "ucif"]),
        ("ent_dly_acct_txn_sum", ["txn_dt", "chnl", "gcif", "acct_num"]),
        ("ent_mo_acct_actv_sum", ["gcif", "acct_num", "rview_mo"]),
    ]
    rows = []

    for tbl_name, key_cols in checkpoints:
        if tbl_name not in loaded:
            continue
        base_path = find_baseline_file(baseline_dir, tbl_name)
        if not base_path:
            rows.append({
                "table": tbl_name,
                "column": "(all)",
                "matched_rows": None,
                "mismatch_rows": None,
                "max_abs_diff": None,
                "status": "NO_DATAIKU_BASELINE",
            })
            continue

        df_py = loaded[tbl_name].copy()
        df_dk = read_dataset(base_path)
        if not all(k in df_py.columns and k in df_dk.columns for k in key_cols):
            rows.append({
                "table": tbl_name,
                "column": "(keys)",
                "matched_rows": 0,
                "mismatch_rows": None,
                "max_abs_diff": None,
                "status": "MISSING_JOIN_KEYS",
            })
            continue

        for k in key_cols:
            df_py["_k_" + k] = norm_key_series(df_py[k])
            df_dk["_k_" + k] = norm_key_series(df_dk[k])
        mkeys = ["_k_" + k for k in key_cols]

        common_num_cols = [
            c for c in df_py.columns
            if c in df_dk.columns
            and c not in key_cols
            and not c.startswith("_k_")
            and (
                c.endswith("_amt")
                or c.endswith("_cnt")
                or c.endswith("_adb")
                or c.endswith("_ratio")
                or c.endswith("_capital")
                or c.endswith("_turnover")
                or c in ("n_directors", "acct_age_days")
            )
        ]

        merged = pd.merge(
            df_py[mkeys + common_num_cols],
            df_dk[mkeys + common_num_cols],
            on=mkeys,
            how="inner",
            suffixes=("_py", "_dk"),
        )

        for col in common_num_cols:
            a = pd.to_numeric(merged[col + "_py"], errors="coerce")
            b = pd.to_numeric(merged[col + "_dk"], errors="coerce")
            both_null = a.isna() & b.isna()
            diff = (a - b).abs()
            mismatch = (~both_null) & (diff.isna() | (diff > tol))
            mm_cnt = int(mismatch.sum())
            max_d = float(diff.max()) if diff.notna().any() else 0.0
            rows.append({
                "table": tbl_name,
                "column": col,
                "matched_rows": len(merged),
                "mismatch_rows": mm_cnt,
                "max_abs_diff": round(max_d, 6),
                "status": "PASS" if mm_cnt == 0 else "DIFF",
            })

    return pd.DataFrame(rows)


def tier2_review_summary_diff(loaded, baseline_dir):
    """Side-by-side comparison of AAR_CUST_REVIEW_SUMMARY per UCIF."""
    if "aar_cust_review_summary" not in loaded:
        return pd.DataFrame()
    df_py = loaded["aar_cust_review_summary"].copy()
    df_py["_k_ucif"] = norm_key_series(df_py["ucif"])

    base_path = find_baseline_file(baseline_dir, "aar_cust_review_summary")
    if not base_path:
        out = df_py[["wrkf_id", "ucif", "cncld", "fnl_sts", "fl_writeup", "ta_comt_cmbn"]].copy()
        out["comparison_status"] = "NO_DATAIKU_BASELINE"
        return out

    df_dk = read_dataset(base_path)
    df_dk["_k_ucif"] = norm_key_series(df_dk["ucif"])

    merged = pd.merge(
        df_py[["_k_ucif", "wrkf_id", "ucif", "cncld", "fnl_sts", "fl_writeup", "ta_comt_cmbn"]],
        df_dk[["_k_ucif", "cncld", "fnl_sts", "fl_writeup", "ta_comt_cmbn"]],
        on="_k_ucif",
        how="outer",
        suffixes=("_py", "_dk"),
    )

    def _eq(a, b):
        return a.fillna("").astype(str).str.strip() == b.fillna("").astype(str).str.strip()

    merged["fnl_sts_match"] = _eq(merged["fnl_sts_py"], merged["fnl_sts_dk"])
    merged["cncld_match"] = _eq(merged["cncld_py"], merged["cncld_dk"])
    merged["fl_writeup_match"] = _eq(merged["fl_writeup_py"], merged["fl_writeup_dk"])
    merged["ta_comt_match"] = _eq(merged["ta_comt_cmbn_py"], merged["ta_comt_cmbn_dk"])

    cols = [
        "_k_ucif", "wrkf_id", "ucif",
        "fnl_sts_py", "fnl_sts_dk", "fnl_sts_match",
        "cncld_py", "cncld_dk", "cncld_match",
        "fl_writeup_match", "ta_comt_match",
        "fl_writeup_py", "fl_writeup_dk",
        "ta_comt_cmbn_py", "ta_comt_cmbn_dk",
    ]
    return merged[[c for c in cols if c in merged.columns]]


def write_excel_report(report_path, sheets):
    with pd.ExcelWriter(report_path, engine="openpyxl") as writer:
        for name, df in sheets:
            sheet_df = df if (df is not None and not df.empty) else pd.DataFrame({"info": ["No records"]})
            sheet_df.to_excel(writer, sheet_name=name[:31], index=False)
            ws = writer.sheets[name[:31]]
            for idx, col in enumerate(sheet_df.columns, 1):
                max_len = max(
                    [len(str(col))] + [min(60, len(str(v))) for v in sheet_df[col].head(200).tolist()]
                )
                col_letter = ws.cell(row=1, column=idx).column_letter
                ws.column_dimensions[col_letter].width = max(12, max_len + 3)


def main():
    parser = argparse.ArgumentParser(description="4-Tier validator & Dataiku diff for AAR Entities local test.")
    parser.add_argument("--config", default=os.path.join(SCRIPT_DIR, "test_params.json"))
    parser.add_argument("--tolerance", type=float, default=0.01, help="Numeric comparison tolerance (default 0.01).")
    args = parser.parse_args()

    cfg = load_config(args.config)
    data_dir = cfg["_data_dir"]
    baseline_dir = os.path.join(data_dir, "dataiku_baseline")

    print("=== Tier 1: Checking 27 Output Tables (Existence, Row Counts, PK Uniqueness) ===")
    df_health, loaded = tier1_health_checks(data_dir)
    print(df_health[["level", "table", "tier", "status", "row_count", "pk_duplicates", "distinct_ucifs"]].to_string(index=False))

    print("\n=== Tier 1: Population Conservation & Template Sanity ===")
    df_pop, df_tokens = tier1_population_and_template_checks(loaded)
    print(df_pop.to_string(index=False))

    print("\n=== Tier 2 & 3: Rule Flag Confusion Matrix (PySpark vs Dataiku) ===")
    df_rules = tier2_rule_confusion_matrix(loaded, baseline_dir)
    if not df_rules.empty:
        print(df_rules[["table", "flag_column", "pyspark_hits_1", "both_1", "pyspark_only_1", "dataiku_only_1", "match_pct"]].head(35).to_string(index=False))

    df_num = tier2_numeric_checkpoint_diffs(loaded, baseline_dir, args.tolerance)
    df_rev = tier2_review_summary_diff(loaded, baseline_dir)

    report_path = os.path.join(data_dir, "validation_report.xlsx")
    write_excel_report(report_path, [
        ("1_Table_Health_PK", df_health),
        ("2_Population_Sanity", df_pop),
        ("3_Rule_Hit_Rates_And_Diff", df_rules),
        ("4_Numeric_Checkpoint_Diffs", df_num),
        ("5_Review_Summary_Diff", df_rev),
        ("6_Unreplaced_Tokens", df_tokens),
    ])
    print("\nExcel reconciliation report written to: {0}".format(report_path))

    # Exit non-zero if any Tier 1 FAIL occurred
    fail_health = int((df_health["status"].str.startswith("FAIL")).sum())
    fail_pop = int((df_pop["status"] == "FAIL").sum()) if not df_pop.empty else 0
    if fail_health > 0 or fail_pop > 0:
        print("\nSUMMARY: {0} table health failure(s), {1} population/template failure(s).".format(fail_health, fail_pop))
        return 1
    print("\nSUMMARY: All Tier 1 health and sanity gates passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
