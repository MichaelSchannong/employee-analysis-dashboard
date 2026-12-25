-- Cleaning of employee data in SQLite.
-- Requirement: the table medarbejdere_raw exists with all columns as text.
-- The columns are: Navn (name), Fødselsdag (birthday, DD-MM-YYYY), Startdato (start date, DD-MM-YYYY), Stilling (department).

DROP TABLE IF EXISTS medarbejdere_ren;
-- Removes the cleaned table if it already exists, so the script can be run again.

CREATE TABLE medarbejdere_ren AS
-- Creates the cleaned table from the query below.
WITH trimmet AS (
    -- Step 1: removes spaces at the start and end of every text field.
    SELECT
        TRIM(Navn)        AS navn,
        TRIM(Fødselsdag)  AS fødselsdag_tekst,
        TRIM(Startdato)   AS startdato_tekst,
        TRIM(Stilling)    AS stilling
    FROM medarbejdere_raw
),
datoer AS (
    -- Step 2: converts the dates from DD-MM-YYYY to YYYY-MM-DD, so SQLite can calculate with them.
    SELECT
        navn,
        stilling,
        -- Takes the year, month and day from the text and puts them in the order year-month-day.
        substr(fødselsdag_tekst, 7, 4) || '-' || substr(fødselsdag_tekst, 4, 2) || '-' || substr(fødselsdag_tekst, 1, 2) AS fødselsdag,
        substr(startdato_tekst, 7, 4)  || '-' || substr(startdato_tekst, 4, 2)  || '-' || substr(startdato_tekst, 1, 2)  AS startdato
    FROM trimmet
),
uden_dubletter AS (
    -- Step 3: numbers the rows within each name and birthday group. The earliest start date gets number 1.
    -- The same name and birthday count as one employee.
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY navn, fødselsdag ORDER BY startdato) AS rækkenummer
    FROM datoer
)
-- Step 4: selects the columns for the final table and calculates the new values.
SELECT
    navn,
    fødselsdag,
    startdato,
    stilling,
    -- Age: the year difference, minus 1 if the birthday has not yet passed this year.
    CAST(strftime('%Y', date('now')) AS INTEGER)
        - CAST(strftime('%Y', fødselsdag) AS INTEGER)
        - (strftime('%m%d', date('now')) < strftime('%m%d', fødselsdag)) AS alder,
    -- Years in the company: days since the start date, divided by 365 and rounded to one decimal.
    ROUND((julianday(date('now')) - julianday(startdato)) / 365.0, 1) AS år_i_virksomheden,
    -- Flag: 1 if the employee was under 16 at the start date, otherwise 0.
    CASE
        WHEN julianday(startdato) - julianday(fødselsdag) < 16 * 365 THEN 1
        ELSE 0
    END AS tjek_startdato
FROM uden_dubletter
-- Keeps only the first row in each group, so there are no duplicates.
WHERE rækkenummer = 1;
