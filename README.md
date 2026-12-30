# Running Data SQL

> **Em português:** análise em SQL de 670 atividades minhas registradas no Strava (corridas, caminhadas e treinos de 2021 a 2026). Estou aprendendo SQL com este projeto: cada pergunta em `queries/` é respondida por mim, e as conclusões entram aqui no fim.

SQL analysis of my own training data: 670 activities exported from Strava, from my first run in August 2021 to December 2026.

**Status:** in progress. I am learning SQL with this project. The 12 questions in [`queries/`](queries) are being answered one by one, and the findings section will be written from those results.

## Why this dataset

It is data I know well, so I can tell when a query result is wrong. In 2026 I went from 9:49 to 6:34 min/km and ran 666 km, and I want to understand what drove that: volume, weekly consistency, weather or shoes.

## The data

| Table | Rows | What it holds |
| --- | --- | --- |
| `atividades` | 670 | One row per activity: date, time, type, distance, moving time, elevation, effort, race flag |
| `clima` | 568 | Weather at the start of each activity: condition, temperature, feels-like, wind, humidity |
| `tenis` | 3 | Running shoes and their total distance |

Column names are in Portuguese, as in the original export. [`schema.sql`](schema.sql) has every column with an English comment.

| Activity type | Count |
| --- | --- |
| Caminhada (walk) | 434 |
| Corrida (run) | 160 |
| Treino (workout) | 54 |
| Pedal (ride) | 13 |
| Força (strength) | 7 |
| Futebol (football) | 2 |

**Privacy:** Strava activity IDs were replaced with sequential numbers and free-text descriptions were removed. There is no GPS data.

## Getting started

The database is SQLite, a single file that needs no server.

```bash
sqlite3 data/corridas.db
```

```sql
SELECT tipo, COUNT(*) AS total
FROM atividades
GROUP BY tipo
ORDER BY total DESC;
```

You can also open `data/corridas.db` in [DB Browser for SQLite](https://sqlitebrowser.org/) or load the CSV files in `data/` into Excel, Power BI or any other database.

## Questions

| # | Question | Skills |
| --- | --- | --- |
| 01 | How many activities of each type? | `GROUP BY`, `COUNT` |
| 02 | Running km per year | `substr`, `SUM`, `ROUND` |
| 03 | The 5 longest runs of 2026 | `ORDER BY`, `LIMIT` |
| 04 | Running km per month in 2026 | grouping by month |
| 05 | Average pace per month | weighted average |
| 06 | Favorite weekday to run | grouping and sorting |
| 07 | Weeks with 3 or more runs | `HAVING`, subquery |
| 08 | Does rain slow me down? | `JOIN`, `CASE` |
| 09 | Pace by temperature range | `JOIN`, `CASE` |
| 10 | Kilometers per shoe | `JOIN` |
| 11 | Races and their pace | filtering, calculated columns |
| 12 | Month-over-month change | window function `LAG` |

## Findings

To be written from the query results.

## Stack

SQLite · SQL · Strava export
