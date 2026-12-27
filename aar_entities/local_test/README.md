# AAR Entities — Local PySpark 2.4.8 Test Harness

Run and validate all **20 untouched production PySpark SQL packages** (aligned to `AAR_Entities_Mapping_V3.md`) in `../aar_entities_pyspark/` locally against **200-UCIF Parquet extracts**, without modifying production SQL or connecting to a Hadoop/Hive cluster.

## 1. Prerequisites (Windows Laptop)

1. **Python 3.7.9** (virtual environment recommended)
2. **Java 8 (JDK 8)** — *mandatory for PySpark 2.4.8 (Spark 2.4.x does not support Java 11+)*:
   ```powershell
   setx JAVA_HOME "C:\Program Files\Java\jdk1.8.0_xxx"
   ```
3. **Hadoop `winutils.exe` (Hadoop 2.7)** for writing local Parquet on Windows:
   ```powershell
   setx HADOOP_HOME "C:\hadoop"   # containing C:\hadoop\bin\winutils.exe
   ```
4. **Install Python dependencies:**
   ```powershell
   cd d:\projects\aar\aar_entities\local_test
   pip install -r requirements.txt
   ```

---

## 2. Folder Layout

Initialize the `data/` folder tree automatically:
```powershell
python run_local_pipeline.py --init-folders
```

This creates:
```text
d:\projects\aar\aar_entities\data\
├── inputs\
│   ├── my_eprd_tb_fcc_cdd\        # 2 tables (cdd_mo_acct_bal, cdd_mo_acct_lmt)
│   ├── my_eprd_tb_si\             # 13 active V3 tables (CBS, SVG, Cards, Experian, Refs; 5 KIV WL4 Remit/eSTR excluded)
│   ├── my_eprd_tb_stg\            # 1 table (s943015_aar_ref_writeup)
│   ├── my_eprd_tb_utl\            # 1 table (tran_ref_core)
│   ├── my_eprd_td_hdp_transit\    # 3 tables (acct_mo_snap, cust_mo_snap, prod_mo_snap)
│   └── sg_eprd_tb_si\             # 8 tables (TRT party/industry/watchlist/cross-ref)
├── interim\
│   └── my_eprd_tb_fcc_cdd\        # 17 interim Parquet outputs (auto-generated)
├── final\
│   └── my_eprd_tb_fcc_cdd\        # 3 final presentation outputs (auto-generated):
│                                  #   - aar_ent_cust_prfl.parquet
│                                  #   - aar_cust_review_summary.parquet
│                                  #   - aar_acct_actv_mo_snap.parquet
└── dataiku_baseline\              # Optional: drop Dataiku Parquet/CSV exports here for automated diff
```

> **Schema aliases:** If any source files were extracted from view schemas (`my_eprd_vr_si` / `sg_eprd_vr_si`), `test_params.json` automatically checks those folders as fallbacks.
> **Partition columns:** Ensure every extracted Parquet file retains its `year`, `month`, `day` (and `me_dt` where applicable) columns, and pull lookup/reference tables in full.

---

## 3. Configure & Run

1. **Edit [test_params.json](test_params.json)** so `REDW_3B.VAR_*` and `FCC_DM.VAR_*` dates match your 200-UCIF extract run date and 12-month review window.
2. **Verify all 28 active V3 input Parquet files & dry-run SQL compilation:**
   ```powershell
   python run_local_pipeline.py --check-inputs
   python run_local_pipeline.py --dry-run
   ```
   *(Compiled SQL files are written to `data\_compiled_sql\` for easy inspection.)*
3. **Execute all 20 V3 packages in exact topological DAG order (Levels 0 → 7):**
   ```powershell
   python run_local_pipeline.py
   ```
   *(You can resume mid-DAG with `--start-from PKG_ENT_ACCT_RISK_PRFL` or re-run one package with `--only PKG_AAR_CUST_REVIEW_SUMMARY` — upstream outputs are auto-loaded from `data\interim\`.)*

---

## 4. Validate & Reconcile Against Dataiku

Place your Dataiku baseline Parquet or CSV exports (e.g., `ENT_ACCT_RISK_PRFL.parquet`, `ENT_CUST_RISK_PRFL.parquet`, `AAR_CUST_REVIEW_SUMMARY.parquet`, `ENT_YR_REV_ACCT_MTRC.parquet`) into `data\dataiku_baseline\`, then run:

```powershell
python validate_and_diff.py
```

This runs all **4 validation tiers** and produces **`data\validation_report.xlsx`** with 6 tabs:
1. **`1_Table_Health_PK`** — Row counts, column counts, and PK uniqueness across all 20 V3 output tables.
2. **`2_Population_Sanity`** — 200-UCIF conservation check, non-null `cncld`/`fnl_sts`, `fnl_sts` distribution, and CASA WL1–WL3 null checks.
3. **`3_Rule_Hit_Rates_And_Diff`** — `2×2` confusion matrix (`both_1`, `pyspark_only_1`, `dataiku_only_1`, `both_0`) for BR1–BR10, OOS, and WL1–WL3, auto-classified into **`BUCKET_A_EXPECTED_FIX`** vs. **`BUCKET_B_INVESTIGATE`**.
4. **`4_Numeric_Checkpoint_Diffs`** — Numeric tolerance diff (±0.01) across spine and metric-mart tables.
5. **`5_Review_Summary_Diff`** — Side-by-side per-UCIF comparison of `fnl_sts`, `cncld`, `fl_writeup`, and `ta_comt_cmbn`.
6. **`6_Unreplaced_Tokens`** — Lists any unreplaced `<<param>>` tokens detected in generated narratives.
