# Part 2 – NumPy & Pandas Data Wrangling

## Project
FoodSafety Insights: Restaurant Inspection Intelligence

## Overview
This section uses NumPy and Pandas to clean, transform,
analyze and summarize restaurant inspection datasets.

## Dataset
Four CSV files are included in the data/Datasets folder:
- establishments.csv
- inspections.csv
- violations.csv
- violation_codes.csv

## Requirements
- Python 3.10+
- pandas
- numpy
- matplotlib
- jupyter

## Installation
Install dependencies:

pip install -r requirements.txt

## Running the Project
Open FoodSafety_Insights_Part2.ipynb in Jupyter Notebook
or Google Colab and run the cells from top to bottom.

The notebook uses the committed CSV files and does not
require an external database connection.

## Data Cleaning
The project performs:
- Text standardization and borough correction
- ZIP code cleanup
- Date parsing and placeholder removal
- Numeric score conversion and validation
- Exact duplicate and repeated-visit removal
- Orphan record removal
- Violation-code reference merging
- Missing-value reporting

A data-quality log records more than 15 issues,
their affected rows and planned handling.

## Missing Values
Missing permit dates are retained because they cannot
be reliably inferred.

Missing inspection scores are not invented.
Missing grades are flagged and should only be derived
from valid scores when appropriate. Pending grades
are preserved.

Unknown violation codes are retained and identified
rather than assigned invented attributes.

Previous inspection scores for first visits remain
missing because no earlier visit exists.

## Duplicate Handling
Exact duplicate rows are removed.
Repeated visits are identified using establishment ID,
inspection date and standardized inspection type.
One record is retained for each repeated-visit group.

## Analysis
The notebook includes:
- Validated merges and anti-joins
- Long-to-wide violation pivot
- Previous inspection and repeat-offender features
- NumPy arrays and vectorized grade rules
- Score normalization and percentile analysis
- Monthly borough comparisons and quarterly summaries
- Borough, cuisine and business-size aggregation
- Pivot tables, crosstabs and violation proportions

## Repeat-Offender Definition
An establishment is flagged when it has at least
two initial inspections with a score of 28 or higher.
Re-inspections are excluded from this calculation.

## Business Size
- Small: 1 outlet
- Medium: 2–5 outlets
- Large: 6 or more outlets
- Unknown: missing outlet count

## Limitations
Results are descriptive and depend on the quality
and completeness of the supplied dataset.

## AI Assistance
AI tools were used to assist with coding,
debugging and documentation.
