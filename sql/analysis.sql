-- HMRC September 2026 — Procurement Spend Analysis
-- Run the CREATE TABLE statement first, import the original CSV into it,
-- then run the remaining statements.
-- CSV import settings in pgAdmin: CSV, header yes, comma delimiter, WIN1252.

-- 1. Preserve the raw CSV fields as text.
CREATE TABLE IF NOT EXISTS public.hmrc_expenditure_raw (
    department_family TEXT,
    entity TEXT,
    transaction_date TEXT,
    expense_type TEXT,
    expense_area TEXT,
    supplier TEXT,
    transaction_number TEXT,
    amount TEXT,
    description TEXT,
    supplier_postcode TEXT
);

-- 2. Confirm the number of imported records (expected: 1,340).
SELECT COUNT(*) AS total_records
FROM public.hmrc_expenditure_raw;

-- 3. Inspect a sample.
SELECT *
FROM public.hmrc_expenditure_raw
LIMIT 10;

-- 4. Create a reusable, analysis-ready view; raw data remains unchanged.
CREATE OR REPLACE VIEW public.hmrc_expenditure_clean AS
SELECT
    department_family,
    entity,
    TO_DATE(transaction_date, 'DD/MM/YYYY') AS transaction_date,
    expense_type,
    expense_area,
    supplier,
    transaction_number,
    REPLACE(REPLACE(amount, '£', ''), ',', '')::NUMERIC(15,2) AS amount_gbp,
    description,
    supplier_postcode
FROM public.hmrc_expenditure_raw;

-- 5. Net reported expenditure (expected: 267310438.87).
SELECT SUM(amount_gbp) AS net_expenditure
FROM public.hmrc_expenditure_clean;

-- 6. Gross positive expenditure (expected: 272791706.55).
SELECT SUM(amount_gbp) AS gross_positive_expenditure
FROM public.hmrc_expenditure_clean
WHERE amount_gbp > 0;

-- 7. Negative entries (expected: 32, sum -5481267.68).
SELECT COUNT(*) AS negative_transactions,
       SUM(amount_gbp) AS total_negative_amount
FROM public.hmrc_expenditure_clean
WHERE amount_gbp < 0;

-- 8. Top five suppliers and their share of net expenditure.
SELECT supplier,
       SUM(amount_gbp) AS total_spend,
       ROUND(SUM(amount_gbp) * 100.0 /
             (SELECT SUM(amount_gbp) FROM public.hmrc_expenditure_clean), 2)
           AS spend_percentage
FROM public.hmrc_expenditure_clean
GROUP BY supplier
ORDER BY total_spend DESC
LIMIT 5;

-- 9. Combined top-five supplier expenditure and percentage.
WITH top_five_suppliers AS (
    SELECT supplier, SUM(amount_gbp) AS total_spend
    FROM public.hmrc_expenditure_clean
    GROUP BY supplier
    ORDER BY total_spend DESC
    LIMIT 5
)
SELECT SUM(total_spend) AS top_five_spend,
       ROUND(SUM(total_spend) * 100.0 /
             (SELECT SUM(amount_gbp) FROM public.hmrc_expenditure_clean), 2)
           AS top_five_percentage
FROM top_five_suppliers;

-- 10. Top five expense types.
SELECT expense_type,
       SUM(amount_gbp) AS total_spend,
       ROUND(SUM(amount_gbp) * 100.0 /
             (SELECT SUM(amount_gbp) FROM public.hmrc_expenditure_clean), 2)
           AS spend_percentage
FROM public.hmrc_expenditure_clean
GROUP BY expense_type
ORDER BY total_spend DESC
LIMIT 5;

-- 11. Top five expense areas.
SELECT expense_area,
       SUM(amount_gbp) AS total_spend,
       ROUND(SUM(amount_gbp) * 100.0 /
             (SELECT SUM(amount_gbp) FROM public.hmrc_expenditure_clean), 2)
           AS spend_percentage
FROM public.hmrc_expenditure_clean
GROUP BY expense_area
ORDER BY total_spend DESC
LIMIT 5;

-- 12. Largest expense types within CDIO - Core.
SELECT expense_type,
       SUM(amount_gbp) AS total_spend,
       ROUND(SUM(amount_gbp) * 100.0 /
             (SELECT SUM(amount_gbp)
              FROM public.hmrc_expenditure_clean
              WHERE expense_area = 'CDIO - Core'), 2)
           AS percentage_of_cdio_spend
FROM public.hmrc_expenditure_clean
WHERE expense_area = 'CDIO - Core'
GROUP BY expense_type
ORDER BY total_spend DESC
LIMIT 5;

-- 13. Top suppliers for PROJECT Mandays Supp within CDIO - Core.
SELECT supplier,
       SUM(amount_gbp) AS total_spend,
       ROUND(SUM(amount_gbp) * 100.0 /
             (SELECT SUM(amount_gbp)
              FROM public.hmrc_expenditure_clean
              WHERE expense_area = 'CDIO - Core'
                AND expense_type = 'PROJECT Mandays Supp'), 2)
           AS percentage_of_category
FROM public.hmrc_expenditure_clean
WHERE expense_area = 'CDIO - Core'
  AND expense_type = 'PROJECT Mandays Supp'
GROUP BY supplier
ORDER BY total_spend DESC
LIMIT 5;
