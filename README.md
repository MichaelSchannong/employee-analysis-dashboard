# 👥 Employee Analysis — Power BI

**Who works here, how old are they, and how long have they stayed?**

This project is an HR overview of 135 employees across administration, warehouse, customer service and sales. It started as a one-page Power BI dashboard. The notebooks in this repo clean the source data, reproduce the dashboard figures and add an analysis of where the workforce is concentrated, how old it is and how long people have stayed.

> All names and data are **fictitious** test data.

![Dashboard](dashboard/dashboard.png)

## Why this analysis

HR needs to know where experience sits and when people are likely to leave. The main question is whether the company can replace experienced people in time. Age and tenure per department answer part of that. Pay, gender and leave are not included in the data, so this project cannot answer questions about equal pay or gender balance.

## Data

| Field | Meaning |
|---|---|
| `Navn` | Name (fictitious) |
| `Fødselsdag` | Date of birth, `DD-MM-YYYY` in the source |
| `Startdato` | Start date, `DD-MM-YYYY` in the source |
| `Stilling` | Department: Lager (warehouse), Kundeservice, Administration or Salg |

The source file is an Excel workbook with one sheet, `Medarbejdere`, and 135 rows. Its XML parts are inside the `.xlsx` zip, and the notebooks read it as text so that no values change before they are checked.

## Method

1. **Clean** (`notebooks/01_rens_data.ipynb`). Check for missing values, extra spaces, duplicate rows, invalid dates and unknown departments. Parse the dates, and save the result as `data/employee-analysis_clean.csv`. The raw file is not changed.
2. **Derive**. Age is calculated from the birthday and today's date. Tenure is years since the start date. A flag marks start dates before age 16.
3. **Analyse** (`notebooks/02_analyse.ipynb`). Count by department, age group and tenure group. Compare the results with the dashboard and write an assessment.

Age and tenure depend on today's date, so the figures change over time.

## Findings

- **Warehouse is the largest department.** 80 of 135 employees (59.3 %) work in the warehouse. Blue-collar in the dashboard means warehouse, so 59 % / 41 % is a simplification.
- **Warehouse is also the oldest.** The median age is 46, against 35 in administration and customer service. 30 of 80 warehouse employees (37.5 %) are aged 50–59, and 32 (40 %) are 50 or older.
- **Customer service is the second-oldest.** 7 of 20 (35 %) are 50 or older.
- **Sales is the youngest group in the 40s.** 8 of 15 are aged 40–49, and nobody is aged 50–59.
- **Experience sits in the middle of careers.** The warehouse has 28 employees with 11–15 years and 27 with 6–10 years. Only 8 have 16–20 years.
- **Succession risk.** If the 30 warehouse employees aged 50–59 stay in their jobs, all of them reach 60 within ten years.

## Dashboard vs. data

The dashboard PDF was removed from the repo, but the image is kept. The figures in the notebooks were read from the PDF by hand, and they do not fully match the current data:

- Administration has one person more in the 20–29 group and one fewer in the 30–39 group.
- The split between "under 1 year" and "1–5 years" in tenure differs. The total under 6 years matches.

Since age only increases over time, a dashboard built on an earlier date should not have fewer people in the younger groups. The difference is likely due to a different version of the data. Refresh the dashboard from `data/employee-analysis_clean.csv` before using it for decisions.

## Limitations

- The data is fictitious.
- There is no pay, gender, leave or leadership data. Equal pay and gender balance cannot be analysed.
- Age and tenure are calculated from today's date.
- 17 employees have a start date before age 16, and 12 of them work in the warehouse. Their start dates should be checked before tenure figures are used.
- Small groups can identify individuals. Sales has 15 employees, so results by age group and department should be shown only in aggregate.

## Folder structure

| Folder | Content |
|---|---|
| `data/` | Source data and the cleaned CSV (fictitious) |
| `dashboard/` | Dashboard image |
| `SQL/` | SQL cleaning script (`oprydning.sql`) and notebook (`01_oprydning_sql.ipynb`) that repeats the Python cleaning in SQLite and checks the result against the CSV |
| `notebooks/` | Python notebooks, run in order: `00_oversigt.ipynb` (overview), `01_rens_data.ipynb` (clean data), `02_analyse.ipynb` (analysis and comparison with the dashboard). See [notebooks/README.md](notebooks/README.md) for inputs, outputs and how to run them. |

## Files

| File | Content |
|---|---|
| [data/employee-analysis_dataset.xlsx](data/employee-analysis_dataset.xlsx) | Raw data: name, birthday, start date and position. Not changed. |
| [data/employee-analysis_clean.csv](data/employee-analysis_clean.csv) | Cleaned data made by `01_rens_data.ipynb`, with age, tenure and a check flag for start dates before age 16 |

## How to run

1. Install the packages: `pip install pandas openpyxl`
2. Open the notebooks from the `notebooks/` folder, so the `data/` path resolves.
3. Run `01_rens_data.ipynb` before `02_analyse.ipynb`.

Start with [notebooks/00_oversigt.ipynb](notebooks/00_oversigt.ipynb) to check the folder layout and the figures.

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
