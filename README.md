# Hospital Infection Surveillance Database — PostgreSQL

**A relational database built from scratch: conceptual ER model → normalised schema → ETL → analytical SQL → programmable database objects.**

Originally a database systems assignment at TUM, extended independently into a full analytics layer with window functions, views and user-defined functions.

> ⚠️ **All data in this repository is synthetic.** It was generated for teaching purposes and contains no real patients, staff or hospital records.

---

## The scenario

A hospital needs to track nosocomial (hospital-acquired) infection outbreaks: which wards are affected, which patients belong to which case, which doctors are assigned, and which laboratory samples and tests link back to each case. Infection control then needs to answer questions such as *which ward is heating up*, *how is clinical workload distributed*, and *how long are patients staying*.

---

## Data model

Seven tables, third normal form, with referential integrity enforced at the database level.

| Table | Role | Notable design decisions |
|---|---|---|
| `people` | Doctors and patients | Single-table inheritance via a `role` discriminator (`CHECK (role IN (1,2))`), with role-specific attributes nullable |
| `cases` | Infection outbreak cases | `CHECK` constraint on status; FK to the lead doctor |
| `involves` | Case ↔ patient | Composite primary key `(case_id, patient_id)` — models the many-to-many relationship and prevents duplicate enrolment |
| `works_on` | Doctor ↔ case, with assignment period | Carries `start_date` / `end_date` as relationship attributes |
| `samples` | Laboratory samples | Composite key `(case_id, storage_id)` — a weak entity dependent on its case |
| `sample_patient` | Sample ↔ patient | Resolves the ternary relationship |
| `tests` | Test events | Links case, doctor and patient with a timestamp |

**Integrity is enforced in the schema, not in the application:** `CHECK` constraints on enumerated values (case status, doctor rank, sample source status), `NOT NULL` on every business-critical attribute, composite primary keys on all associative tables, and foreign keys throughout.

📐 ER diagram: [`00_docs/finalSubmissionPart1.drawio.pdf`](00_docs/finalSubmissionPart1.drawio.pdf) · editable source: `00_docs/01relation.drawio.xml`

---

## Repository structure

The folders are numbered in execution order, so the whole pipeline is reproducible top to bottom.

```
00_docs/      ER diagram + seven source CSVs
01_schema/    DDL — table definitions, keys, constraints
02_staging/   ETL — bulk load of all CSVs via psql \copy
03_dml_basics/ DML — INSERT / UPDATE against the live model
04_queries/   Business queries derived from the conceptual model
05_analytics_sql/ Analytical SQL — window functions, ranking, subqueries
06_programming_sql/ Views and user-defined functions
```

---

## Analytical SQL highlights

`05_analytics_sql/` and `06_programming_sql/`

**Outbreak timing — interval between consecutive cases per ward**
`LAG() OVER (PARTITION BY ward ORDER BY detection_datetime)` computes the gap since the previous case in the same ward. A shrinking gap is the early signal of an active outbreak.

**Ward risk level — rolling case volume**
A CTE with `COUNT(*) OVER (PARTITION BY ward ORDER BY detection_datetime ROWS BETWEEN 7 PRECEDING AND CURRENT ROW)` builds a moving window, from which average and peak weekly case load per ward are derived.

**Clinical workload ranking within departments**
`DENSE_RANK() OVER (PARTITION BY department ORDER BY COUNT(case_id) DESC)` ranks doctors by caseload *inside* their own department, so surgery is not compared against radiology.

**Doctors carrying above-average caseload**
`HAVING COUNT(...) > (SELECT AVG(...) FROM (...))` — a nested aggregate that compares each doctor against the hospital-wide mean, for identifying overload risk.

**Reusable database objects**
- `v_case_summary` — a view aggregating patient count and doctor count per case, using `LEFT JOIN` so that cases with no linked patients are still visible
- `avg_patient_stay_days()` — SQL function returning average length of stay, with `COALESCE(discharge_date, CURRENT_DATE)` so currently admitted patients are handled correctly
- `doctor_case_count(doctor_id)` — parameterised function for per-doctor caseload

Also demonstrated across the query layer: inner joins across four tables, `EXISTS` correlated subqueries, `::time` casts for time-of-day filtering, `LIKE` pattern matching, and conditional aggregation.

---

## How to run

```bash
createdb hospital
psql -d hospital -f 01_schema/relation_schema.sql
psql -d hospital -f 02_staging/import.sql   # adjust the CSV paths to your local clone
psql -d hospital -f 06_programming_sql/v_case_summary.sql
```

Then execute any script in `04_` / `05_` to reproduce the analysis.

**Environment:** PostgreSQL 16 · VS Code with SQLTools

---

## What this project demonstrates

Database work that goes past writing `SELECT` statements: translating a domain into a normalised model, encoding business rules as constraints, loading real files into it, and then building an analytical and programmable layer on top. This is the foundation layer of the analyst workflow — everything downstream depends on the model being right.

---

## Related repositories

- **[My_Data_Analysis_portfolio-](https://github.com/Techflow-lab/My_Data_Analysis_portfolio-)** — end-to-end analytics portfolio: SQL cleaning, Python EDA, Power BI dashboards.
- **[it-ds-journey](https://github.com/Techflow-lab/it-ds-journey)** — statistics, hypothesis testing and optimisation modelling.

---
