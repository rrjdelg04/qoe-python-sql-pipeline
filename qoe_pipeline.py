import sqlite3
from pathlib import Path
import pandas as pd
from openpyxl.styles import Font, PatternFill, Alignment
from openpyxl.utils import get_column_letter
DB_PATH = Path("data/qoe_financials.db")
SQL_DIR = Path("sql")
OUTPUT_PATH = Path("output/qoe_scorecard.xlsx")

DB_PATH.parent.mkdir(parents=True, exist_ok=True)
OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)

with sqlite3.connect(DB_PATH) as conn:
    # 1. Build schema & seed 10-K data
    conn.executescript((SQL_DIR / "01_create_tables.sql").read_text())
    conn.executescript((SQL_DIR / "02_seed_data.sql").read_text())

    # 2. Load raw table & computed QoE query into pandas
    raw_df = pd.read_sql_query("""
        SELECT c.ticker, f.*
        FROM annual_financials f
        JOIN companies c ON f.company_id = c.company_id
        ORDER BY c.ticker, f.fiscal_year
    """, conn)

    qoe_df = pd.read_sql_query((SQL_DIR / "03_qoe_queries.sql").read_text(), conn)

# 3. Export automated multi-tab Excel scorecard
with pd.ExcelWriter(OUTPUT_PATH, engine="openpyxl") as writer:
    qoe_df.to_excel(writer, sheet_name="QoE_Scorecard", index=False)
    raw_df.to_excel(writer, sheet_name="Raw_10K_Data", index=False)
# 4. Polish QoE_Scorecard tab
    ws = writer.sheets["QoE_Scorecard"]
    ws.freeze_panes = "A2"

    # Style header row
    header_fill = PatternFill("solid", fgColor="1B365D")
    header_font = Font(color="FFFFFF", bold=True)
    for cell in ws[1]:
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal="center")

    # Format numbers & highlight FLAG cells
    flag_fill = PatternFill("solid", fgColor="FED7D7")
    flag_font = Font(color="742A2A", bold=True)

    for row in ws.iter_rows(min_row=2, max_row=ws.max_row):
        row[2].number_format = '#,##0;(#,##0);"-"'   # revenue
        row[3].number_format = '0.0"%"'              # rev_yoy_pct
        row[4].number_format = '0.0"%"'              # ar_yoy_pct
        row[5].number_format = '#,##0;(#,##0);"-"'   # free_cash_flow

        if "FLAG" in str(row[6].value):
            row[6].fill = flag_fill
            row[6].font = flag_font

    # Auto-fit column widths on both tabs
    for sheet in writer.sheets.values():
        for col in sheet.columns:
            max_len = max(len(str(cell.value or "")) for cell in col)
            sheet.column_dimensions[get_column_letter(col[0].column)].width = max_len + 4
print(f"Pipeline complete! Saved scorecard to {OUTPUT_PATH}")
print("\nPreview of QoE Scorecard:")
print(qoe_df.to_string(index=False))
