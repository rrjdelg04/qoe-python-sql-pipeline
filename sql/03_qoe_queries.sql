WITH base AS (
    SELECT
        c.ticker,
        f.fiscal_year,
        f.revenue,
        f.accounts_receivable,
        f.operating_cash_flow - f.capex AS free_cash_flow,
        LAG(f.revenue) OVER (PARTITION BY c.ticker ORDER BY f.fiscal_year) AS prev_rev,
        LAG(f.accounts_receivable) OVER (PARTITION BY c.ticker ORDER BY f.fiscal_year) AS prev_ar
    FROM annual_financials f
    JOIN companies c ON f.company_id = c.company_id
)
SELECT
    ticker,
    fiscal_year,
    revenue,
    ROUND((revenue - prev_rev) / prev_rev * 100.0, 1) AS rev_yoy_pct,
    ROUND((accounts_receivable - prev_ar) / prev_ar * 100.0, 1) AS ar_yoy_pct,
    free_cash_flow,
    CASE
        WHEN prev_rev IS NULL THEN 'n/a (base year)'
        WHEN ((accounts_receivable - prev_ar) / prev_ar) > ((revenue - prev_rev) / prev_rev)
            THEN 'FLAG: AR > Rev Growth'
        ELSE 'OK'
    END AS ar_flag
FROM base
ORDER BY ticker, fiscal_year;