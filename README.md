# CodeJudge SQL Queries - Part 2

## Objective

Write SQL queries for the CodeJudge database and document output validation.

## Files

| File | Purpose |
|---|---|
| `queries.sql` | All required SQL queries with comments |
| `query_outputs.md` | Output summaries and validation notes |
| `sql_reasoning.md` | Explanations for LEFT JOIN, HAVING, subquery, duplicates, and edge cases |

## How To Use

1. Import the CodeJudge CSV files into SQLite.
2. Apply the clean schema from Part 1 if required.
3. Run:

```bash
sqlite3 codejudge.db < queries.sql
```

4. Copy small result samples or summaries into `query_outputs.md`.

## Note

The SQL assumes the column names used in the Part 1 schema. If the provided CSV headers differ, update table or column names before final execution.

