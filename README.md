# Automated Quality of Earnings (QoE) Pipeline — SQLite, Python & Excel

Automated **SQLite + Python (`pandas` & `openpyxl`)** pipeline that modernizes a manual FY2023–FY2025 Excel QoE analysis for **BATRA**, **MSGE**, and **TKO** using SEC Form 10-K filings.

## What It Does
- Stores normalized 10-K financials in a relational SQLite database (`sql/01_create_tables.sql`, `sql/02_seed_data.sql`)
- Computes YoY Revenue Growth, Accounts Receivable (AR) Growth, Free Cash Flow (FCF), and automated `FLAG: AR > Rev Growth` red flags using SQL window functions (`sql/03_qoe_queries.sql`)
- Exports a styled, multi-tab Excel scorecard (`output/qoe_scorecard.xlsx`) with frozen headers, auto-fitted columns, number formatting, and red-highlighted flag cells (`qoe_pipeline.py`)

## Key Findings (FY2023–FY2025)
- **MSGE (Strong):** Cleanest earnings quality with positive free cash flow every year and strong cash conversion (`3.08x` CFO/NI in FY2025), though FY2024 briefly flagged AR growth (`+20.9%`) outpacing revenue (`+12.7%`).
- **TKO (Adequate):** Explosive top-line growth (`+68.9%` in FY2025) and standout cash flow (`$1.16B` FCF), but triggered a `FLAG: AR > Rev Growth` alert in FY2025 (`+203.3%` AR growth vs. `+68.9%` revenue growth).
- **BATRA (Adequate):** Steady revenue growth (`+10.5%` in FY2025) and healthy AR collection (`-32.9%` YoY), but heavy CapEx kept free cash flow negative across all three years (`-$26.1M` in FY2025).

## How to Run
```bash
pip install pandas openpyxl
python qoe_pipeline.py
