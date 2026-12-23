# 👥 Employee Analysis — Power BI

**Who works here, how old are they, and how long have they stayed?**

A one-page HR overview of 135 employees across administration, warehouse, customer service and sales.

> All names and data are **fictitious** test data.

![Dashboard](dashboard.png)

## What it shows

- **Warehouse is the largest department:** 80 of 135 employees (59 %)
- **A generation shift is coming:** 30 of the 80 warehouse employees (38 %) are aged 50–59
- **Tenure:** years in the company per department, from under 1 year to 16–20 years
- **Blue vs. white collar:** 59 % / 41 %

## Files

| File | Content |
|---|---|
| [employee-analysis-dashboard.pdf](employee-analysis-dashboard.pdf) | The dashboard as PDF |
| [employee-analysis_dataset.xlsx](employee-analysis_dataset.xlsx) | Name, birthday, start date and position |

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
