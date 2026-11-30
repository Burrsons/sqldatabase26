# SQL practice: wholesales.duckdb

Exercises for every SQL topic in the course, using the TPC-H wholesale data in `wholesales.duckdb`.

| Table      | Rows      | What it is                                          |
|------------|-----------|-----------------------------------------------------|
| `region`   | 5         | AFRICA, AMERICA, ASIA, EUROPE, MIDDLE EAST          |
| `nation`   | 25        | `n_regionkey` → region                              |
| `customer` | 150 000   | `c_nationkey` → nation                              |
| `supplier` | 10 000    | `s_nationkey` → nation                              |
| `part`     | 200 000   | products                                            |
| `partsupp` | 800 000   | which supplier sells which part (`ps_partkey`, `ps_suppkey`) |
| `orders`   | 1 500 000 | `o_custkey` → customer                              |
| `lineitem` | 6 001 215 | order lines: `l_orderkey` → orders, `l_partkey`, `l_suppkey` |

## How to practise

1. Open an exercise file in `exercises/` and write your query under each `-- Exercise`.
2. Each exercise lists the **expected result** (row count and usually the values), so you can check yourself.
3. Only look in `solutions/` after you've tried.

Run a file or a single query from the repo root:

```bash
duckdb wholesales.duckdb                  # interactive, then:  .read practice/exercises/12_joins.sql
duckdb wholesales.duckdb -c "SELECT COUNT(*) FROM orders"
```

Python topics (17 connect, 18 pandas, 22 SQL injection):

```bash
uv run --with duckdb --with pandas python practice/exercises/python_17_18_22.py
```

DuckDB locks the database file, so close DBeaver/VS Code connections before running the Python file.

## Topics

| File | Course topic |
|------|--------------|
| 03_sql_introduction | SHOW, DESCRIBE, SUMMARIZE |
| 04_querying_data | SELECT, aliases, ORDER BY, LIMIT, DISTINCT |
| 05_filtering | WHERE, AND/OR, BETWEEN, IN, LIKE |
| 06_crud_operations | CREATE, INSERT, UPDATE, DELETE, ALTER (in a `practice` schema) |
| 07_grouping_data | aggregates, GROUP BY, HAVING |
| 08_strings | string functions, split_part, regexp |
| 09_temporal_data | dates, date_trunc, date_diff, intervals |
| 10_enforce_constraints | PK, NOT NULL, UNIQUE, CHECK, FK, with deliberate errors |
| 11_set_operations | UNION (ALL), INTERSECT, EXCEPT |
| 12_joins | inner, left, multi-table, self join |
| 13_subquery | scalar, IN, EXISTS, correlated |
| 14_views | views and temp views |
| 15_cte | WITH, chained and recursive CTEs |
| 16_window_functions | ranking, LAG, running totals, moving averages, NTILE |
| 21_macros | scalar and table macros |
| a1_duckdb_tricks | EXCLUDE, REPLACE, COLUMNS, GROUP BY ALL, PIVOT, arg_max, lists, COPY |
| python_17_18_22 | Python connection, pandas, SQL injection |

The CRUD, constraint, view and macro exercises create and then drop their own objects in the `practice` schema
(or as TEMP objects), so the original tables are never changed. `a1` exercise 9 writes `nation_export.parquet`
into the folder you run it from.
