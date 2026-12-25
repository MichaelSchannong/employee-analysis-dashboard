# 👥 Employee Analysis — Power BI

**Who works here, how old are they, and how long have they stayed?**

A one-page HR overview of 135 employees across administration, warehouse, customer service and sales.

> All names and data are **fictitious** test data.

![Dashboard](dashboard/dashboard.png)

## What it shows

- **Warehouse is the largest department:** 80 of 135 employees (59 %)
- **A generation shift is coming:** 30 of the 80 warehouse employees (38 %) are aged 50–59
- **Tenure:** years in the company per department, from under 1 year to 16–20 years
- **Blue vs. white collar:** 59 % / 41 %

## Mappestruktur

| Folder | Content |
|---|---|
| `data/` | Source data (fictitious) |
| `dashboard/` | Dashboard as PDF and image |
| `notebooks/` | Python notebooks, run in order: `00_oversigt.ipynb` (overview), `01_rens_data.ipynb` (clean data), `02_analyse.ipynb` (analysis and comparison with the PDF) |

## Files

| File | Content |
|---|---|
| [dashboard/employee-analysis-dashboard.pdf](dashboard/employee-analysis-dashboard.pdf) | The dashboard as PDF |
| [data/employee-analysis_dataset.xlsx](data/employee-analysis_dataset.xlsx) | Raw data: name, birthday, start date and position. Not changed. |
| [data/employee-analysis_clean.csv](data/employee-analysis_clean.csv) | Cleaned data made by `01_rens_data.ipynb`, with age, tenure and a check flag for start dates before age 16 |

Start with [notebooks/00_oversigt.ipynb](notebooks/00_oversigt.ipynb) to check the data against the numbers above.

## Notes from the analysis

- The PDF does not fully match the current data. Administration has one person difference in age groups, and the split between under 1 year and 1–5 years in tenure differs. The total under 6 years matches. Refresh the dashboard before using it for decisions.
- 17 employees have a start date before age 16. 12 of them work in the warehouse. Check their start dates before using tenure figures.
- Warehouse is the department to watch: 30 of 80 are aged 50–59, so they reach 60 within ten years if they stay.

<details>
<summary>DAX used</summary>

```dax
Age = DATEDIFF('Employees'[Birthday], TODAY(), YEAR)

YearsInCompany = DATEDIFF('Employees'[StartDate], TODAY(), DAY) / 365

CollarType = IF('Employees'[Position] = "Warehouse", "Blue-Collar", "White-Collar")

Average Age = AVERAGEX('Employees', [Age])

Percent by Department =
DIVIDE(
    COUNTROWS('Employees'),
    CALCULATE(COUNTROWS('Employees'), ALL('Employees')),
    0
)
```

</details>

## Author

**Michael Schannong** · [LinkedIn](https://www.linkedin.com/in/schannong)
