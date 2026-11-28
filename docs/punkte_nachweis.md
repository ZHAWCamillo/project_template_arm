# Punkte-Nachweis

Pro Kriterium: wo es erfüllt ist (Notebook, Zelle, Grafik) und der Bezug zum Unterricht.
Wird laufend ergänzt. Leere Felder = noch nicht umgesetzt.

## Mindestanforderungen

| Nr. | Kriterium | Notebook | Zelle | Grafik / Datei | Bezug Unterricht (SW) |
|---|---|---|---|---|---|
| 1 | Datenbeschaffung per Web-API (und/oder Web Scraping) | 01 | Abschnitte 4–10 (CKAN `package_show`, `datastore_search`, `datastore_search_sql`; Direct Download der Jahres-CSVs; Open-Meteo-API) | data/share/fuss_velo_2023–2025, miv_2023–2025_auswahl, wetter_2023-2025.json | SW07 (Web-API: REST, Request/Response, JSON; Direct Download) |
| 2 | Datenaufbereitung (fehlende Werte, Duplikate, neue Variablen, Anreicherung) | 02 | | | |
| 3 | Speicherung in einer Datenbank | 02 | Abschnitte 2–6 (Verbindung, CREATE TABLE, to_sql, 4 SQL-Abfragen mit JOIN, Weiterarbeit) | db/schema.sql, scripts/lade_sqlite.py, db/verkehr_wetter.db | SW08 (SQLite-Beispiel) |
| 4 | Nicht-grafische und grafische EDA | 03 | | | |
| 5 | Multiple lineare Regression / Regression Tree / Random Forest | 05 | | | |
| 6 | Modellevaluation mit Gütemassen (R², RMSE, MAE) | 05 | | | |
| 7 | Interpretation der Modellresultate und Gütemasse | 05 | | | |
| 8 | Material für Moodle (ZIP) | – | | | |

## Zusatzpunkte

| Nr. | Kriterium | Notebook | Zelle | Grafik / Datei | Bezug Unterricht (SW) |
|---|---|---|---|---|---|
| Z1 | Kreativität | | | | |
| Z2 | MySQL/PostgreSQL + SQL-Abfragen aus Python | 02 | | | |
| Z3 | Geografische Daten integrieren und visualisieren | 03 | | | |
| Z4 | Chi-Quadrat-Test, ANOVA oder Korrelationsanalyse mit p-Wert | 04 | | | |
| Z5 | Mehr als ein Modell für Vorhersagen | 05 | | | |

## Limitationen

Laufend ergänzen, sobald sie in der Analyse sichtbar werden.

- Open-Meteo liefert modellbasierte Werte (Reanalyse) für einen einzigen Punkt; er steht für die ganze Stadt.
- Fussverkehr wird nur an wenigen Zählstellen erfasst (Zählstellen mit Fussdaten 2023/2024/2025: 15 / 3 / 3 von
  46 / 27 / 28) → Aussagen zum Fussverkehr unsicher.
- Messausfälle erscheinen als fehlende Zeilen (nicht als NaN): Zählstellen mit weniger als 90 % der Viertelstunden
  eines Jahres 2023/2024/2025: 25 / 3 / 9; Ausschluss unvollständiger Zählstellen reduziert die Stichprobe.
- Die Fusszählstellen wechseln stark zwischen den Jahren (vollständige Zählstellen-Tage 2023/2024/2025:
  1'720 / 1'056 / 812) → Jahresvergleiche nur mit festem Set von Zählstellen.
- MIV nur an 8 ausgewählten Zählstellen (MIV-Jahresdateien ~450 MB); von der Stadt imputierte Stunden (520) werden
  nicht als Messwerte verwendet.
- Zeitbezug von `DATUM` (Lokalzeit oder UTC) in den Metadaten nicht angegeben – noch offen.
