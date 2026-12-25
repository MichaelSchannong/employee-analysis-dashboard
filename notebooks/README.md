# Notebooks

Denne mappe indeholder analysen af medarbejderdata. Notebooks kører i rækkefølgen 00, 01, 02.

## Filer

| Fil | Formål | Input | Output |
|---|---|---|---|
| `00_oversigt.ipynb` | Viser mappestrukturen og tjekker, at filerne findes | Alle mapper | Ingen |
| `01_rens_data.ipynb` | Indlæser Excel-filen, tjekker kvaliteten og renser data | `data/employee-analysis_dataset.xlsx` | `data/employee-analysis_clean.csv` (135 rækker) |
| `02_analyse.ipynb` | Analyserer alder, anciennitet og stilling, og sammenligner med dashboardet | `data/employee-analysis_clean.csv` | Tabeller i notebooken. Ingen filer. |

Rådata i `data/employee-analysis_dataset.xlsx` ændres ikke.

## Kørsel

1. Installer pakker: `pip install pandas openpyxl`
2. Kør notebooks fra mappen `notebooks/`, så stien til `data/` findes.
3. Kør `01_rens_data.ipynb` før `02_analyse.ipynb`, da analysen læser den rensede fil.

## Resultater fra analysen

- 135 medarbejdere: Lager 80 (59,3 %), Kundeservice 20, Administration 20 og Salg 15.
- Lager er den ældste afdeling. Medianalderen er 46 år, mod 35 i Administration og Kundeservice.
- 30 af 80 på lager (37,5 %) er 50–59 år, og 32 (40 %) er 50 år eller ældre.
- Kundeservice har 7 af 20 (35 %) over 50 år. Salg har ingen i 50–59 år.
- Anciennitet på lager: 28 med 11–15 år, 27 med 6–10 år, 17 med 1–5 år og 8 med 16–20 år.

## Sammenligning med dashboardet

`02_analyse.ipynb` sammenligner tallene med værdier aflæst fra dashboardets PDF. Der er to forskelle:

- Administration har én person mere i 20–29 år og én mindre i 30–39 år.
- Opdelingen mellem "under 1 år" og "1–5 år" i anciennitet stemmer ikke. Den samlede gruppe under 6 år stemmer.

Dashboardet bør opdateres fra den rensede data, før det bruges til beslutninger.

## Begrænsninger

- Datasættet er fiktivt.
- Der er ingen løn- eller kønsdata, så lige løn og ligestilling kan ikke analyseres.
- Alder og anciennitet beregnes ud fra dagens dato, så tallene ændrer sig over tid.
- 17 medarbejdere har en startdato før 16 års alder. 12 af dem er på lager. Startdatoerne bør tjekkes.
- PDF-værdierne er aflæst manuelt fra en roteret PDF og står som faste tal i notebooken.
