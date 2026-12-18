# Part 2 – NumPy & Pandas Data Wrangling

## Project
**FoodSafety Insights: Restaurant Inspection Intelligence**

## Overview
This project uses Python, NumPy and Pandas to clean, transform and analyze restaurant inspection datasets. It focuses on data quality, feature engineering, statistical analysis and business insights.

## Dataset
The project includes four CSV files:

- `establishments.csv`
- `inspections.csv`
- `violations.csv`
- `violation_codes.csv`

All datasets are stored in `data/Datasets/`.

## Technologies Used
- Python
- Pandas
- NumPy
- Matplotlib
- Jupyter Notebook / Google Colab

## Installation

Install the required libraries:

```bash
pip install -r requirements.txt
```

## How to Run

1. Clone or download this repository.
2. Open `FoodSafety_Insights_Part2.ipynb`.
3. Run the notebook cells from top to bottom.

The notebook uses the CSV files included in this project and does not require an external database connection.

## Data Cleaning and Quality Checks

The project includes:

- Text standardization and borough correction.
- ZIP code cleaning.
- Date parsing and placeholder-date removal.
- Numeric score conversion and validation.
- Duplicate and repeated-visit handling.
- Orphan record removal.
- Violation-code reference merging.
- Missing-value analysis.
- A data-quality log covering more than 15 data-quality issues.

## Missing-Value Decisions

- Missing permit dates are retained because they cannot be reliably inferred.
- Missing inspection scores are not invented.
- Missing grades are flagged; valid scores can be used to derive grades where appropriate.
- Pending grades are preserved.
- Unknown violation codes are retained rather than assigned invented attributes.
- Previous inspection scores remain missing for first visits because no earlier visit exists.

## Duplicate Handling

Exact duplicate rows are removed.

Repeated visits are identified using:
- Establishment ID
- Inspection date
- Standardized inspection type

One record is retained for each repeated-visit group.

## Data Analysis

The notebook covers:

- Validated dataset merges and anti-joins.
- Long-to-wide violation pivoting.
- Previous inspection features.
- Repeat-offender identification.
- NumPy arrays and vectorized operations.
- Grade classification and validation.
- Min-max normalization and z-score standardization.
- 90th-percentile score analysis.
- Monthly and quarterly comparisons.
- Borough, cuisine and business-size aggregation.
- Pivot tables and crosstab analysis.
- Violation-category proportions.

## Repeat-Offender Definition

An establishment is classified as a repeat offender when it has at least **two initial inspections with a score of 28 or higher**.

Re-inspections are excluded from this calculation.

## Business Size Classification

- Small: 1 outlet
- Medium: 2–5 outlets
- Large: 6 or more outlets
- Unknown: Missing outlet count

## Limitations

The analysis is descriptive and depends on the accuracy and completeness of the supplied dataset. Unknown and unresolved values are retained where reliable corrections are not possible.

## AI Assistance

AI tools were used to assist with coding, debugging, analysis and documentation.
AI tools were used to assist with coding,
debugging and documentation.
