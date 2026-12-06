# HMRC September 2026 — Procurement Spend Analysis

## Project Overview

An analysis of HMRC's published September 2026 expenditure records to explore where spending is concentrated across suppliers, expense types and organisational areas.

The project uses **Microsoft Excel** for initial data exploration, **PostgreSQL** for data cleaning and validation, and **Power BI** for interactive dashboard development.

### Business Questions

- How much net expenditure was reported for September 2026?
- Which suppliers account for the largest share of expenditure?
- Which expense types and organisational areas account for the most spending?
- Within CDIO - Core, which suppliers account for the largest share of PROJECT Mandays Supp expenditure?
- What procurement considerations emerge from the expenditure patterns?

## Dataset and Scope

- **Source:** HMRC published expenditure data, September 2026
- **Records:** 1,340
- **Reporting period:** September 2026
- **Currency:** GBP (£)
- **Scope:** Published expenditure over £25,000, not necessarily all HMRC organisational expenditure

**Original data source:** [HMRC: Spending over £25,000 — September 2026](https://www.gov.uk/government/publications/hmrc-spending-over-25000-september-2026)

**Publisher:** HM Revenue & Customs (HMRC)  
**Publication date:** 29 October 2026

The original dataset contains ten fields: Department family, Entity, Date, Expense type, Expense area, Supplier, Transaction number, Amount, Description and Supplier Postcode.

## Tools and Methodology

### 1. Microsoft Excel

- Reviewed the original expenditure dataset.
- Converted expenditure amounts into numeric values.
- Investigated duplicate records and negative transactions.
- Created PivotTables to analyse suppliers, expense types and expense areas.
- Calculated expenditure totals and supplier concentration.
- Developed an initial executive summary.

### 2. PostgreSQL 17 and pgAdmin

- Created the `hmrc_spend_analysis` database.
- Imported the original CSV into `hmrc_expenditure_raw`, preserving all ten source columns as text.
- Used WIN1252 encoding to import the original file successfully.
- Created the `hmrc_expenditure_clean` SQL view for data conversion and analysis.
- Used SQL queries to calculate expenditure totals, supplier rankings and category distributions.
- Reconciled SQL results with Excel calculations.

### 3. Power BI

- Imported and transformed the expenditure dataset using Power Query.
- Created DAX measures for net expenditure, gross positive expenditure, negative expenditure, record counts and supplier concentration.
- Developed two interactive report pages.
- Configured cross-filtering and tooltips to support expenditure exploration.
- Validated Power BI figures against the Excel and PostgreSQL results.

## Power BI Dashboard

The Power BI report contains two pages: Executive Overview and Detailed Spend Analysis.

### Executive Overview

![HMRC Executive Overview](powerbi/screenshots/executive-overview.png)

The Executive Overview presents:

- Five expenditure KPIs.
- Top 5 expense types by net expenditure.
- Top 10 suppliers by net expenditure.
- Top 5 expense areas using a treemap.
- Interactive tooltips showing expenditure values and percentage shares.

### Detailed Spend Analysis

![HMRC Detailed Spend Analysis](powerbi/screenshots/detailed-spend-analysis.png)

The Detailed Spend Analysis page includes:

- A matrix heatmap comparing selected expense areas and expense types.
- Key findings from expenditure patterns.
- Potential procurement considerations.
- Data quality observations and analytical limitations.

The matrix displays selected expenditure categories totalling approximately £143.89M. This is a subset of the overall reported net expenditure.

**Power BI report:** [HMRC September 2026 Spend Analysis](powerbi/HMRC_September_2026_Spend_Analysis.pbix)

## Key Findings

### Expenditure Summary

| Measure                                      |          Result |
| -------------------------------------------- | --------------: |
| Records in imported dataset                  |           1,340 |
| Net reported expenditure                     | £267,310,438.87 |
| Gross positive expenditure                   | £272,791,706.55 |
| Negative entries                             |              32 |
| Total of negative entries                    |  −£5,481,267.68 |
| Top five suppliers' combined net expenditure | £115,859,977.98 |
| Top five suppliers' share of net expenditure |          43.34% |

### Five Largest Suppliers by Net Expenditure

| Supplier                | Net expenditure | Share of total |
| ----------------------- | --------------: | -------------: |
| CAPGEMINI               |  £35,688,350.11 |         13.35% |
| Amazon Web Services UK  |  £24,376,667.92 |          9.12% |
| SoftwareOne UK Ltd      |  £20,019,841.32 |          7.49% |
| ACCENTURE (UK) LTD      |  £19,879,518.30 |          7.44% |
| Workman Holding Account |  £15,895,600.33 |          5.95% |

The five largest suppliers account for **43.34%** of reported net expenditure.

### Five Largest Expense Types

| Expense type         | Net expenditure |
| -------------------- | --------------: |
| PROJECT Mandays Supp | £105,059,787.30 |
| Soft Licen Off shelf |  £22,086,866.94 |
| Rent (Irrec VAT)     |  £18,748,094.93 |
| Project Development  |   £8,963,136.76 |
| Office Fit Rec VAT   |   £7,807,440.73 |

PROJECT Mandays Supp accounts for approximately **39.30%** of reported net expenditure.

### Five Largest Expense Areas

| Expense area            | Net expenditure |
| ----------------------- | --------------: |
| CDIO - Core             | £126,024,232.40 |
| Estates                 |  £31,301,529.98 |
| Change Delivery Group   |  £31,102,845.76 |
| Customs Change Delivery |  £10,815,336.49 |
| Locations Programme     |   £8,474,906.64 |

CDIO - Core accounts for approximately **47.15%** of reported net expenditure.

### A Closer Look at CDIO - Core

The three largest expense types within CDIO - Core were:

| Expense type         | Net expenditure |
| -------------------- | --------------: |
| PROJECT Mandays Supp |  £52,859,464.71 |
| Soft Licen Off shelf |  £21,924,022.14 |
| Project Development  |   £8,963,136.76 |

Together, these represent approximately **66.45%** of CDIO - Core expenditure.

For PROJECT Mandays Supp within CDIO - Core, the three largest suppliers were:

| Supplier                       | Net expenditure |
| ------------------------------ | --------------: |
| Amazon Web Services UK         |  £17,966,722.30 |
| COGNIZANT Technology Solutions |   £7,948,312.74 |
| ACCENTURE (UK) LTD             |   £6,079,554.44 |

These suppliers account for approximately **60.53% of PROJECT Mandays Supp expenditure within CDIO - Core**, rather than 60.53% of all CDIO - Core expenditure.

## Procurement Interpretation

### Supplier Concentration

The five largest suppliers account for 43.34% of reported net expenditure.

This provides a starting point for reviewing major supplier relationships, contract coverage and potential dependency risks.

### Project Support Expenditure

PROJECT Mandays Supp represents 39.30% of total reported net expenditure.

Reviewing contract pricing, scope, supplier performance and purchasing arrangements could help identify opportunities for improved value for money.

### Software Licence Management

CDIO - Core recorded approximately £21.92M in off-the-shelf software licence expenditure.

Further investigation could examine licence utilisation, renewal schedules and supplier agreements.

### Organisational Expenditure Concentration

CDIO - Core accounts for approximately 47.15% of reported net expenditure.

Its project-support and software-related expenditure categories provide useful starting points for further procurement analysis.

These observations identify areas for investigation. They do not establish waste, non-compliance, supplier dependency or achievable savings.

## Data Quality and Limitations

- **Reporting scope:** The analysis covers one month of published expenditure over £25,000 and does not represent all organisational expenditure.
- **Duplicate records:** Six exact duplicate rows were identified. Their validity could not be confirmed, so they were retained in the baseline analysis.
- **Negative transactions:** The dataset contains 32 negative entries totalling −£5,481,267.68. Their underlying causes could not be verified.
- **Repeated transaction numbers:** These may represent multiple line items and should not automatically be classified as duplicates.
- **CAPGEMINI adjustment:** A negative entry of −£3,391,353.84 was identified, but its accounting treatment could not be established from the available dataset.
- **Selected matrix categories:** The Detailed Spend Analysis matrix includes five selected expense areas and five expense types, totalling approximately £143.89M.
- **Analytical limitations:** Supplier concentration and expense classifications alone cannot establish contract compliance, supplier risk, value for money or savings opportunities.

## Reproducing the SQL Analysis

1. Create a PostgreSQL database named `hmrc_spend_analysis`.
2. Run `analysis.sql` to create the raw table.
3. Import the original ten-column CSV into `public.hmrc_expenditure_raw` using pgAdmin:
   - Format: CSV
   - Header: Enabled
   - Delimiter: Comma
   - Encoding: WIN1252
4. Run the remaining SQL statements to create the cleaned view and reproduce the analysis.
5. Compare the results with the summary tables above.

**Note:** The date conversion in the supplied SQL view uses `DD/MM/YYYY`. Confirm the source date format before running the conversion.

## Repository Contents

```text
procurement-spend-analysis/
├── README.md
├── analysis.sql
└── powerbi/
    ├── HMRC_September_2026_Spend_Analysis.pbix
    └── screenshots/
        ├── executive-overview.png
        └── detailed-spend-analysis.png
```

## Project Outcome

This project demonstrates an end-to-end procurement spend analysis workflow using Excel, PostgreSQL and Power BI.

It combines data cleaning, SQL querying, financial reconciliation, DAX calculations, interactive visualisation and procurement interpretation to turn published expenditure records into practical analytical insights.

The findings provide a foundation for further investigation into expenditure concentration, supplier relationships and purchasing arrangements.
