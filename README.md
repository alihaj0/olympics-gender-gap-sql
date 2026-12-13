# The Gender Gap Closure: Women at the Olympic Games (1896–2016)

An SQL analysis of how women's participation in the Olympic Games evolved over 120 years, using an Oracle relational database of every Olympic edition from Athens 1896 to Rio 2016.

**Course:** Advanced Databases · M1 MIAGE 2IS · Université Toulouse Capitole (2026)
**Team:** Talha FAKHAR · Ali ALHAJ

## Key findings (Paris 1900 → Rio 2016)

| Measure | Paris 1900 | Rio 2016 |
|---|---|---|
| Women's share of athletes | 1.89 % | 45.01 % |
| Events with female participation | 8 (vs 88 for men) | 149 (vs 170 for men) |
| Delegations (NOC codes) with female athletes | 6 | 202 |
| Female medal-winning entries | 12 | 971 |

- Women were absent in 1896 and first competed in 1900, in 5 leisure sports (croquet, equestrianism, golf, sailing, tennis).
- Women's athletics debuted only in 1928, with 5 events.
- The gap in the number of events narrowed from 80 to 21, and event parity drove headcount parity.
- A data-quality check found 8 records where athletes recorded as female are linked to events labelled "Athletics Men", a limitation documented in the report.

## Database schema

Six relations:

| Table | Content |
|---|---|
| `OGEDITION` | Olympic editions: year, city, season |
| `ATHLETE` | Name, sex, height, weight, NOC |
| `TEAM` | NOC code, team name, region |
| `SPORT` | Sport disciplines |
| `EVENT` | Events within each sport |
| `PARTICIPATION` | Athlete entries: edition, event, age, medal |

## SQL techniques

| File | Phase | Techniques |
|---|---|---|
| `sql/01_foundational_queries.sql` | Exploration | Inner joins, filtering, `MIN`, `DISTINCT` |
| `sql/02_aggregation_queries.sql` | Trends over time | Multi-table `GROUP BY`, `COUNT(DISTINCT)`, ranking with `FETCH FIRST` |
| `sql/03_subquery_queries.sql` | Comparative analysis | Correlated scalar subqueries, inline views, relational division (`NOT EXISTS`), subqueries in `HAVING`, `LEFT JOIN` to keep zero-count editions |
| `sql/04_data_quality_and_summary.sql` | Validation and synthesis | Data-quality check, conditional aggregation (`CASE` inside `COUNT`) |

The full report, with every query's question, result excerpt and interpretation, is in [`report/The_Gender_Gap_Closure.pdf`](report/The_Gender_Gap_Closure.pdf).

## Data

The Olympic database was provided in the course's Oracle environment and is not included here. The queries are written in Oracle SQL (`FETCH FIRST n ROWS ONLY`).
