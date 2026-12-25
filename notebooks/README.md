# Notebooks

This folder contains the analysis of the employee data. Run the notebooks in order: 00, 01, 02.

## Files

| File | Purpose | Input | Output |
|---|---|---|---|
| `00_oversigt.ipynb` | Overview: shows the folder structure and checks that the files exist | All folders | None |
| `01_rens_data.ipynb` | Loads the Excel file, checks the quality and cleans the data | `data/employee-analysis_dataset.xlsx` | `data/employee-analysis_clean.csv` (135 rows) |
| `02_analyse.ipynb` | Analyses age, tenure and department, and compares the results with the dashboard | `data/employee-analysis_clean.csv` | Tables in the notebook. No files. |

The raw data in `data/employee-analysis_dataset.xlsx` is never changed.

## How to run

1. Install the packages: `pip install pandas openpyxl`
2. Run the notebooks from the `notebooks/` folder, so the path to `data/` resolves.
3. Run `01_rens_data.ipynb` before `02_analyse.ipynb`, because the analysis reads the cleaned file.

## Results from the analysis

- 135 employees: warehouse 80 (59.3 %), customer service 20, administration 20 and sales 15.
- The warehouse is the oldest department. The median age is 46, against 35 in administration and customer service.
- 30 of the 80 warehouse employees (37.5 %) are aged 50–59, and 32 (40 %) are 50 or older.
- Customer service has 7 of 20 (35 %) aged 50 or older. Sales has nobody aged 50–59.
- Tenure in the warehouse: 28 with 11–15 years, 27 with 6–10 years, 17 with 1–5 years and 8 with 16–20 years.

## Comparison with the dashboard

`02_analyse.ipynb` compares the figures with values read from the dashboard PDF by hand. There are two differences:

- Administration has one more person aged 20–29 and one fewer aged 30–39.
- The split between "under 1 year" and "1–5 years" in tenure does not match. The total under 6 years matches.

The dashboard should be updated from the cleaned data before it is used for decisions.

## Limitations

- The dataset is fictitious.
- There is no pay, gender or leave data, so equal pay and gender balance cannot be analysed.
- Age and tenure are calculated from today's date, so the figures change over time.
- 17 employees have a start date before age 16. 12 of them are in the warehouse. The start dates should be checked.
- The PDF values are read by hand from a rotated PDF and are stored as fixed numbers in the notebook.
