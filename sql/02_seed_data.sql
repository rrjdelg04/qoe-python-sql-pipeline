INSERT OR IGNORE INTO companies (ticker, company_name, fiscal_ye) VALUES
    ('BATRA', 'Atlanta Braves Holdings, Inc.', 'December 31'),
    ('MSGE',  'Madison Square Garden Entertainment Corp.', 'June 30'),
    ('TKO',   'TKO Group Holdings, Inc.', 'December 31');

INSERT OR REPLACE INTO annual_financials
    (company_id, fiscal_year, revenue, accounts_receivable, operating_income, net_income, operating_cash_flow, capex)
VALUES
    -- BATRA (company_id = 1)
    (1, 2023, 640667, 62922, -46440, -125294, 1626, 69036),
    (1, 2024, 662748, 49991, -39665, -31268, 16631, 86013),
    (1, 2025, 732492, 33566, -13527, -23281, 25236, 51333),
    -- MSGE (company_id = 2)
    (2, 2023, 851495, 63898, 105007, 76044, 135694, 15188),
    (2, 2024, 959265, 77259, 111941, 144300, 111266, 24181),
    (2, 2025, 942734, 66781, 122092, 37431, 115297, 22222),
    -- TKO (company_id = 3)
    (3, 2023, 1674968, 135436, 446663, 175723, 468381, 48633),
    (3, 2024, 2804341, 184056, 282902, 6377, 583410, 74949),
    (3, 2025, 4735151, 558277, 835015, 546290, 1285725, 126953); 
    