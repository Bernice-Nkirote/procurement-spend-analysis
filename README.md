# HMRC September 2026 — Procurement Spend Analysis

## Project overview

An analysis of HMRC's published September 2026 expenditure records to explore where spending is concentrated across suppliers, expense types and organisational areas. The project uses **Excel** for initial data review and PivotTables, **PostgreSQL** for cleaning, validation and analysis, and **Power BI** for dashboard development (planned).

**Business questions**
- How much net expenditure is reported for September 2026?
- Which suppliers account for the largest share of expenditure?
- Which expense types and organisational areas account for the most spending?
- Within CDIO - Core, which suppliers account for the largest share of PROJECT Mandays Supp expenditure?

## Dataset and scope

- **Source:** HMRC published expenditure data, September 2026.
- **Records:** 1,340 rows in the original imported CSV.
- **Fields:** Department family, Entity, Date, Expense type, Expense area, Supplier, Transaction number, Amount, Description, Supplier Postcode.
- **Scope:** One month of published expenditure, not necessarily all HMRC organisational expenditure.


**Original data source:** [HMRC: Spending over £25,000 — September 2026](https://www.gov.uk/government/publications/hmrc-spending-over-25000-september-2026)

**Publisher:** HM Revenue & Customs (HMRC)

**Publication date:** 29 October 2026

**Dataset:** HMRC September 2026 published expenditure over £25,000.


## Tools and workflow

1. **Excel:** Reviewed the original data, created numeric amounts, examined duplicate rows and negative entries, and built PivotTable summaries.
2. **PostgreSQL 17 / pgAdmin:** Imported the original CSV into `hmrc_expenditure_raw` with all ten fields stored as text. The source CSV required **WIN1252** encoding for import because a UTF-8 import rejected the pound-symbol byte.
3. **SQL view:** Created `hmrc_expenditure_clean` to convert dates and amounts for analysis without overwriting the raw data.
4. **Reconciliation:** Compared SQL aggregates with Excel totals and category rankings. All figures below were matched across both tools.
5. **Power BI:** Dashboard development is the next stage; no dashboard is claimed as complete here.

## Key findings

### Expenditure summary

| Measure | Result |
|---|---:|
| Records in imported dataset | 1,340 |
| Net reported expenditure | £267,310,438.87 |
| Gross positive expenditure | £272,791,706.55 |
| Negative entries | 32 |
| Total of negative entries | −£5,481,267.68 |
| Top five suppliers' combined net expenditure | £115,859,977.98 |
| Top five suppliers' share of net expenditure | 43.34% |

### Five largest suppliers by net expenditure

| Supplier | Net expenditure | Share of total net expenditure |
|---|---:|---:|
| CAPGEMINI | £35,688,350.11 | 13.35% |
| Amazon Web Services UK | £24,376,667.92 | 9.12% |
| SoftwareOne UK Ltd | £20,019,841.32 | 7.49% |
| ACCENTURE (UK) LTD | £19,879,518.30 | 7.44% |
| Workman Holding Account | £15,895,600.33 | 5.95% |

### Five largest expense types

| Expense type | Net expenditure |
|---|---:|
| PROJECT Mandays Supp | £105,059,787.30 |
| Soft Licen Off shelf | £22,086,866.94 |
| Rent (Irrec VAT) | £18,748,094.93 |
| Project Development | £8,963,136.76 |
| Office Fit Rec VAT | £7,807,440.73 |

`PROJECT Mandays Supp` accounts for approximately **39.30%** of the reported net expenditure.

### Five largest expense areas

| Expense area | Net expenditure |
|---|---:|
| CDIO - Core | £126,024,232.40 |
| Estates | £31,301,529.98 |
| Change Delivery Group | £31,102,845.76 |
| Customs Change Delivery | £10,815,336.49 |
| Locations Programme | £8,474,906.64 |

CDIO - Core accounts for approximately **47.15%** of reported net expenditure.

### A closer look at CDIO - Core

The three largest expense types within CDIO - Core were:

| Expense type | Net expenditure |
|---|---:|
| PROJECT Mandays Supp | £52,859,464.71 |
| Soft Licen Off shelf | £21,924,022.14 |
| Project Development | £8,963,136.76 |

Together they represent approximately **66.45%** of CDIO - Core expenditure.

For **PROJECT Mandays Supp within CDIO - Core**, the three largest suppliers were:

| Supplier | Net expenditure |
|---|---:|
| Amazon Web Services UK | £17,966,722.30 |
| COGNIZANT Technology Solutions | £7,948,312.74 |
| ACCENTURE (UK) LTD | £6,079,554.44 |

These suppliers account for approximately **60.53% of PROJECT Mandays Supp expenditure within CDIO - Core**. This percentage is **not** their share of all CDIO - Core expenditure.

## Procurement interpretation

- **Supplier concentration:** The five largest suppliers account for 43.34% of the month's reported net expenditure. This helps prioritise supplier and contract reviews, but does not establish dependency or poor performance.
- **Category concentration:** PROJECT Mandays Supp represents 39.30% of the total. Contract coverage, scope, rates and purchasing arrangements would be useful follow-up areas if supporting data were available.
- **Organisational concentration:** CDIO - Core represents 47.15% of the month's expenditure, with project support and software-related categories forming a substantial portion.

These are **areas for investigation**, not findings of waste, non-compliance or achievable savings.

## Data quality and limitations

- The dataset covers **one month**; trends, seasonality and year-on-year comparisons cannot be inferred.
- The report contains **32 negative entries** totalling −£5,481,267.68. Their underlying causes have not been verified; they should not automatically be labelled refunds, credits or savings.
- An Excel duplicate check identified **six exact duplicate rows** (1,340 versus 1,334 after removal). They were **not removed from the baseline** because their status as erroneous duplicates has not been established.
- Repeated transaction numbers may represent multiple line items and should not automatically be treated as duplicate transactions.
- A large negative CAPGEMINI entry (−£3,391,353.84) was noted for further investigation; its underlying accounting treatment could not be established from the one-month dataset.
- Supplier concentration and expense classifications alone cannot determine contract compliance, supplier risk, value for money or savings opportunities.

## Reproducing the SQL analysis

1. Create a PostgreSQL database named `hmrc_spend_analysis`.
2. Run `analysis.sql` to create the raw table.
3. Import the **original 10-column CSV** into `public.hmrc_expenditure_raw` using pgAdmin's Import/Export tool: CSV, header enabled, comma delimiter, **WIN1252** encoding. Keep the source column order.
4. Run the remaining statements in `analysis.sql` to create the cleaned view and reproduce the analyses.
5. Compare the results with the summary tables above.

**Note:** The date conversion in the supplied view uses `DD/MM/YYYY`, matching the format used during this project. If the downloaded source uses another format, check it before creating the view.

## Repository contents

```text
hmrc-september-2026-spend-analysis/
├── README.md
├── analysis.sql
└── dashboard/                 # Add Power BI outputs when completed
```

## Next steps

- Build a Power BI dashboard with expenditure KPIs, supplier rankings, category and expense-area breakdowns.
- Add screenshots and a short explanation of dashboard interactions.
- Document any additional data checks or changes to the analysis.
