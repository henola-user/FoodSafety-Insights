
# FoodSafety Insights - Part 1

## Project Overview
This project analyses restaurant inspection data using Python.

## Technologies
- Python
- Pandas
- Google Colab

## Part 1 Work Completed
- Data loading and cleaning
- Borough and cuisine cleaning
- ZIP code cleaning
- Date cleaning
- Duplicate and orphan record removal
- Score and violation analysis
- Grade classification
- Risk classification
- Python functions and assertions
- Lists, dictionaries and sets
- For loops and while loops
- Break and continue
- Variable scope
- Character and word counting

## Grade Thresholds
- A: Score 0 to 13
- B: Score 14 to 27
- C: Score above 27
- Missing scores are ungraded.

## Risk Classification
- High risk: Grade C or at least 3 critical violations
- Elevated risk: Grade B
- Watch: Grade A with critical violations
- Low risk: Grade A without critical violations
- Closed: Closed by DOH
- Pre-permit: Pre-permit inspection
- Unscored: Missing score

## Final Cleaned Data Counts
- Establishments: 7,600
- Inspections: 31,739
- Violations: 101,701

## Dataset
The project uses the synthetic restaurant inspection dataset
provided for this coursework.

## Installation
Run:

pip install -r requirements.txt

## Running the Project
Open the notebook in Google Colab and run the cells.

## AI Disclosure
AI assistance was used for coding guidance,
debugging and documentation support.

## Final Cleaning Results

- Establishments: 7,600
- Cleaned inspections: 31,739
- Cleaned violations: 101,701

## Grade Summary

- Grade A: 19,854
- Grade B: 7,757
- Grade C: 3,432
- Unscored grades: 696

## Risk Summary

- Low risk: 19,596
- Elevated risk: 7,571
- High risk: 2,557
- Closed: 1,021
- Unscored: 666
- Pre-permit: 168
- Watch: 160
