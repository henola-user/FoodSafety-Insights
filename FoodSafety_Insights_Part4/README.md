
# FoodSafety Insights – Part 4: SQL

## Project Overview
This project analyzes restaurant inspections using SQLite and SQL.

## Database Engine
SQLite using Python's built-in sqlite3 library.

## Tables
1. establishments
2. inspections
3. violations
4. violation_codes

## Data Preparation
- Removed 444 exact duplicate inspection rows.
- Standardized violation codes.
- Added placeholder records for unmatched references.
- Converted numeric columns.
- Added inspection year and month columns.
- Preserved unusual and negative inspection scores.

## Database Counts

| Table | Rows |
|---|---:|
| Establishments | 7,636 |
| Inspections | 32,020 |
| Violations | 102,404 |
| Violation Codes | 27 |

All foreign key checks returned zero violations.

## SQL Topics Covered
- Basic SELECT queries
- Filtering and sorting
- GROUP BY and aggregate functions
- INNER JOIN and LEFT JOIN
- Anti-joins and join fan-out
- Common Table Expressions (CTEs)
- ROW_NUMBER, RANK and DENSE_RANK
- NTILE, running totals and LAG
- Inspector priority ranking

## Cross-check
SQL and Pandas row counts matched for establishments,
inspections and violations.

## Dialect Comparison
SQLite and MySQL differences are documented in the notebook.

## Commissioner Briefing
- Facility and maintenance violations were the most common.
- Temperature control was another major category.
- T01 was the most frequent violation code.
- Some establishments had up to 13 inspections.
- Extreme scores require data-quality review.
- Borough names and grades contain inconsistencies.

## Limitations
This is a synthetic dataset, not actual public health data.
Inconsistent labels and unusual scores may affect comparisons.

## Files
- FoodSafety_Insights_Part4.ipynb
- schema.sql
- queries.sql
- README.md
- data/

## Run Order
1. Prepare and clean the CSV files.
2. Create the SQLite database using schema.sql.
3. Load the four CSV tables.
4. Run queries.sql.
5. Review the notebook and Commissioner briefing.
