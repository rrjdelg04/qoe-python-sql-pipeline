CREATE TABLE IF NOT EXISTS companies (
    company_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    ticker       TEXT NOT NULL UNIQUE,
    company_name TEXT NOT NULL,
    sector       TEXT DEFAULT 'Sports & Live Entertainment',
    fiscal_ye    TEXT -- e.g., 'December 31' or 'June 30'
);

CREATE TABLE IF NOT EXISTS annual_financials (
    id                  INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id          INTEGER NOT NULL,
    fiscal_year         INTEGER NOT NULL,
    revenue             REAL NOT NULL,    -- in $ thousands
    accounts_receivable REAL NOT NULL,    -- in $ thousands
    operating_income    REAL,             -- in $ thousands
    net_income          REAL,             -- in $ thousands
    operating_cash_flow REAL,             -- in $ thousands
    capex               REAL DEFAULT 0.0, -- positive number, in $ thousands
    FOREIGN KEY (company_id) REFERENCES companies(company_id),
    UNIQUE (company_id, fiscal_year)
);