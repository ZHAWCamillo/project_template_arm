# Punkte-Nachweis

Pro Kriterium: wo es erfüllt ist (Notebook, Zelle, Grafik) und der Bezug zum Unterricht.
Wird laufend ergänzt. Leere Felder = noch nicht umgesetzt.

## Mindestanforderungen

| Nr. | Kriterium | Notebook | Zelle | Grafik / Datei | Bezug Unterricht (SW) |
|---|---|---|---|---|---|
| 1 | Datenbeschaffung per Web-API (und/oder Web Scraping) | 01 | Abschnitte 4–10 (CKAN `package_show`, `datastore_search`, `datastore_search_sql`; Direct Download der Jahres-CSVs; Open-Meteo-API) | data/share/fuss_velo_2023–2025, miv_2023–2025_auswahl, wetter_2023-2025.json | SW07 (Web-API: REST, Request/Response, JSON; Direct Download) |
| 2 | Datenaufbereitung (fehlende Werte, Duplikate, neue Variablen, Anreicherung) | 02 | Abschnitte 7–16 (Datentypen, `isna`, `duplicated`/`drop_duplicates`, Zeitumstellung, `melt`/`groupby` zu Tageswerten, Messfehler vs. Ausreisser mit IQR, ID-Wechsel, festes Set, `pd.cut`, `.assign`/`lambda`, Feiertage via `holidays`, MCAR/MAR, `.str.extract`, LV95 → WGS84, Skalenniveaus) | figures/aufbereitung_ausreisser_boxplot.png, data/processed/tageswerte_analyse.csv, data/processed/zaehlstellen.csv | SW08/SW09 (Data Cleaning, neue Variablen, Daten kombinieren); SW07 (Skalenniveaus); SW11 (Koordinatensysteme) |
| 3 | Speicherung in einer Datenbank | 02 | Abschnitte 2–6 (Verbindung, CREATE TABLE, to_sql, 4 SQL-Abfragen mit JOIN, Weiterarbeit); Abschnitt 17 (CREATE TABLE der Tageswerte, to_sql, Analysedatensatz per JOIN über 4 Tabellen mit WHERE) | db/schema.sql, db/schema_tageswerte.sql, scripts/lade_sqlite.py, db/verkehr_wetter.db | SW08 (SQLite-Beispiel) |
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
  46 / 27 / 28). Im festen Set (≥ 90 % gültige Tage in jedem Jahr) bleibt **eine** Fusszählstelle (3015); 3279 ist ab
  Dezember 2024 defekt → Aussagen zum Fussverkehr gelten für einen Standort.
- Velo-Set: 13 Zählstellen, teils nahe beieinander (2989/4241/4249 innerhalb ~20 m, 732/1037 ~30 m; getrennte Zähler).
- Ausfälle der Fusszählstelle 3015 direkt nach starkem Schneefall (4 Tage) sind MAR → der Schnee-Effekt beim
  Fussverkehr wird eher unterschätzt. Velo/MIV: Ausfälle ohne Bezug zum Wetter (eher MCAR).
- Tage mit 90 bis < 100 % der Intervalle gelten als vollständig; ihre Tagessumme ist leicht zu tief (MIV 247, Velo 31,
  Fuss 24 Tage), weil fehlende Werte nicht geschätzt werden.
- ID-Wechsel am selben Standort: 60 → 4262, 3598 → 4270, 4268 → 4269 zusammengeführt; 3008 → 4267 nicht (Niveau 43 %).
- Feiertage nur laut Package `holidays` (CH, ZH): 9 pro Jahr, ohne Berchtoldstag.
- Messausfälle erscheinen als fehlende Zeilen (nicht als NaN): Zählstellen mit weniger als 90 % der Viertelstunden
  eines Jahres 2023/2024/2025: 25 / 3 / 9; Ausschluss unvollständiger Zählstellen reduziert die Stichprobe.
- Die Fusszählstellen wechseln stark zwischen den Jahren (vollständige Zählstellen-Tage 2023/2024/2025:
  1'720 / 1'056 / 812) → Jahresvergleiche nur mit festem Set von Zählstellen.
- MIV nur an 8 ausgewählten Zählstellen (MIV-Jahresdateien ~450 MB); von der Stadt imputierte Stunden (520) und
  fehlende Stunden (2'936) werden nicht als Messwerte verwendet.
- Zeitbezug: Die Zeitstempel sind Lokalzeit (Europe/Zurich). Nachweis: Die Stunde 02:00–02:59 kommt am letzten
  Oktobersonntag doppelt vor, im März fehlt sie (Notebook 02, Abschnitt 8). Die wiederholte Stunde bleibt erhalten.
