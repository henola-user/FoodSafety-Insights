# FoodSafety Insights – Part 3
## Visualization, Exploratory Data Analysis and Business Thinking

This project analyzes restaurant inspection data using Python, Pandas, Matplotlib and Seaborn.

## Project Contents
- FoodSafety_Insights_Part3.ipynb
- data/
- part3_charts/

## Key Findings
- Historical inspection scores performed best in the back-test.
- History method poor-score precision: 53.82%.
- History method C-level precision: 22.19%.
- Poor visits captured: 30.12%.
- C-level visits captured: 39.81%.
- 89.23% of eligible poor-scoring visits received follow-up within 60 days.
- Old Quarter had a mix-adjusted score difference of -0.45 points.

## Inspection Funnel

| Stage | Visits |
|---|---:|
| Eligible initial visits | 20644 |
| Poor-scoring visits | 7889 |
| Re-inspected within 60 days | 7039 |
| Received Grade A | 5169 |

## Back-test Results

| Method | Poor Precision | C-level Precision |
|---|---:|---:|
| History | 53.82% | 22.19% |
| Cuisine | 41.93% | 16.67% |
| Business Size | 31.00% | 8.39% |
| Random | 35.35% | 11.25% |

## Limitations
Results are descriptive, not causal. Missing values, inconsistent labels and the limited back-test period affect interpretation.

## How to Run
Open FoodSafety_Insights_Part3.ipynb in Google Colab and run the cells in order.
