# GenBI
Personal Exploration: combining data modeling and open-source GenBI 

## Project Context — Zomato dbt + Semantic Layer + Wren AI

## 1. Overview & Background
This repository starts from a production-style `dbt` + `DuckDB` project (originally built in `dbt-cert-prep/dbt-project`) with `staging -> intermediate -> core -> marts` layers, data tests, unit tests, incremental models, snapshots, and governance configs.

**End Goal:** Replicate and modernize an end-to-end AI analytics / Text-to-SQL workflow (inspired by the old Python-script-based Zomato AI project) by replacing custom Python schema-prompting scripts with a governed **Semantic Layer** and **open-source Wren AI (MDL / GenBI)**.

---

## 2. Personal Goals
1. **Goal 1 — Embedded Semantic Layer:**
   - Implement/migrate the dbt Semantic Layer using the **embedded** style (defining `semantic_models:` / metrics alongside each model's `.yml` rather than in a separate folder).
2. **Goal 2 — Explore Open-Source Wren AI:**
   - Set up open-source **Wren AI**, connect it to **DuckDB** and the dbt project metadata (`manifest.json` / models), and build natural-language Text-to-SQL / GenBI querying on top of the semantic layer instead of manual Python scripts.

---

## 3. Starting Stack
- **Warehouse:** DuckDB (`dbt-duckdb` 1.10.0, local file `dbt.duckdb`)
- **Transformation:** `dbt-core` (1.10.22), `dbt_utils`
- **Data:** Local CSV seeds in `seeds/` (plus a lightweight 1,000-order CI sample in `ci/seeds/`)
- **Core & Mart Models:** `dim_restaurant`, `dim_customer`, `fact_order`, `fact_order_item`, `mart_order_city_currency_day_utc`, `mart_order_item_city_currency_day_utc`, `mart_order_restaurant_currency_day_utc`, `mart_delivery_city_hour_utc`

---

## 4. Roadmap & Action Plan
- [ ] **Setup & First Push:** Update `.gitignore` (`target/`, `dbt_packages/`, `logs/`, `*.duckdb`, `seeds/*.csv`, `profiles.yml`, `state/`, `prod-artifacts/`, `.DS_Store`, `!ci/profiles.yml`), `git init`, and push initial baseline to GitHub.
- [ ] **Verify Environment:** Confirm `dbt-duckdb` works (`dbt debug`).
- [ ] **Baseline Build:** Run `dbt build` to verify all models, seeds, snapshots, and tests pass cleanly.
- [ ] **Semantic Layer Migration:** Consolidate/implement embedded `semantic_models:` and metrics in model `.yml` files, then re-run `dbt parse` / `dbt build` so `target/manifest.json` is up to date.
- [ ] **Learn Wren AI:** Study Wren AI architecture, MDL (Modeling Definition Language), and dbt/DuckDB integration.
- [ ] **Implement Wren AI:** Connect Wren AI to DuckDB + dbt metadata, validate generated SQL against `core`/`marts`, and document the end-to-end workflow in `README.md`.

---

## 5. Practical Constraints to Keep in Mind
- **DuckDB Single-Process Lock:** Only one process can hold a write lock on `dbt.duckdb` at a time. Close dbt/IDE extensions or mount `dbt.duckdb` read-only when Wren AI queries it.
- **Keep Secrets & Heavy Data Out of Git:** Never commit `profiles.yml`, `.env`, `*.duckdb`, or full `seeds/*.csv` (keep `profiles.yml.example` for setup instructions).
