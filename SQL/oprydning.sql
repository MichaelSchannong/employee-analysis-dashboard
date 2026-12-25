-- Oprydning af medarbejderdata i SQLite.
-- Forudsætning: tabellen medarbejdere_raw findes med alle kolonner som tekst.
-- Kolonnerne er: Navn, Fødselsdag (DD-MM-YYYY), Startdato (DD-MM-YYYY), Stilling.

DROP TABLE IF EXISTS medarbejdere_ren;

CREATE TABLE medarbejdere_ren AS
WITH trimmet AS (
    SELECT
        TRIM(Navn)        AS navn,
        TRIM(Fødselsdag)  AS fødselsdag_tekst,
        TRIM(Startdato)   AS startdato_tekst,
        TRIM(Stilling)    AS stilling
    FROM medarbejdere_raw
),
datoer AS (
    SELECT
        navn,
        stilling,
        substr(fødselsdag_tekst, 7, 4) || '-' || substr(fødselsdag_tekst, 4, 2) || '-' || substr(fødselsdag_tekst, 1, 2) AS fødselsdag,
        substr(startdato_tekst, 7, 4)  || '-' || substr(startdato_tekst, 4, 2)  || '-' || substr(startdato_tekst, 1, 2)  AS startdato
    FROM trimmet
),
uden_dubletter AS (
    -- Samme navn og fødselsdag tæller som én medarbejder. Den tidligste startdato beholdes.
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY navn, fødselsdag ORDER BY startdato) AS rækkenummer
    FROM datoer
)
SELECT
    navn,
    fødselsdag,
    startdato,
    stilling,
    CAST(strftime('%Y', date('now')) AS INTEGER)
        - CAST(strftime('%Y', fødselsdag) AS INTEGER)
        - (strftime('%m%d', date('now')) < strftime('%m%d', fødselsdag)) AS alder,
    ROUND((julianday(date('now')) - julianday(startdato)) / 365.0, 1) AS år_i_virksomheden,
    CASE
        WHEN julianday(startdato) - julianday(fødselsdag) < 16 * 365 THEN 1
        ELSE 0
    END AS tjek_startdato
FROM uden_dubletter
WHERE rækkenummer = 1;
