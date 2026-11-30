"""Solutions: 17 python_connect_duckdb, 18 pandas_duckdb, 22 sql_injection.

Run from the repo root:   uv run --with duckdb --with pandas python practice/solutions/python_17_18_22.py
(Close other programs that have wholesales.duckdb open first - DuckDB locks the file.)
"""
from pathlib import Path

import duckdb
import pandas as pd

DB = Path(__file__).resolve().parents[2] / "wholesales.duckdb"


# ---------------------------------------------------------------- 17 connect
def ex1_connect():
    """Exercise 1: Open a READ-ONLY connection to wholesales.duckdb and return it."""
    return duckdb.connect(str(DB), read_only=True)


def ex2_count_customers(con):
    """Exercise 2: Return the number of customers as a Python int (use .fetchone())."""
    return con.execute("SELECT COUNT(*) FROM customer").fetchone()[0]


def ex3_nation_names(con):
    """Exercise 3: Return a Python list of all nation names, sorted A-Z (use .fetchall())."""
    return [row[0] for row in con.execute("SELECT n_name FROM nation ORDER BY n_name").fetchall()]


def ex4_orders_in_year(con, year):
    """Exercise 4: Return the number of orders in `year`. Pass the year as a PARAMETER (?), not with an f-string."""
    return con.execute("SELECT COUNT(*) FROM orders WHERE year(o_orderdate) = ?", [year]).fetchone()[0]


# ----------------------------------------------------------------- 18 pandas
def ex5_segment_df(con):
    """Exercise 5: Return a pandas DataFrame with c_mktsegment and n_customers per segment (use .df())."""
    return con.execute(
        "SELECT c_mktsegment, COUNT(*) AS n_customers FROM customer GROUP BY ALL ORDER BY ALL"
    ).df()


def ex6_pandas_then_sql(con):
    """Exercise 6: Load the nation table into a DataFrame `nations`, then use DuckDB SQL ON THAT DATAFRAME
    (refer to it by its variable name) to count nations per n_regionkey. Return the result as a DataFrame."""
    nations = con.execute("SELECT * FROM nation").df()
    return duckdb.sql("SELECT n_regionkey, COUNT(*) AS n FROM nations GROUP BY ALL ORDER BY ALL").df()


def ex7_pandas_groupby(con):
    """Exercise 7: Get the 1995 orders as a DataFrame and compute the average o_totalprice per o_orderpriority
    with PANDAS (groupby), rounded to 2 decimals. Return a pandas Series indexed by priority."""
    df = con.execute("SELECT o_orderpriority, o_totalprice FROM orders WHERE year(o_orderdate) = 1995").df()
    return df.groupby("o_orderpriority")["o_totalprice"].mean().astype(float).round(2)


def ex8_dataframe_to_table():
    """Exercise 8: Create a DataFrame with columns name and score (3 rows). In an IN-MEMORY DuckDB connection,
    create a table `scores` from it and return the average score from SQL."""
    scores_df = pd.DataFrame({"name": ["Anna", "Bert", "Cecilia"], "score": [7, 9, 8]})
    mem = duckdb.connect()  # in-memory
    mem.execute("CREATE TABLE scores AS SELECT * FROM scores_df")
    return mem.execute("SELECT AVG(score) FROM scores").fetchone()[0]


# ---------------------------------------------------------- 22 SQL injection
def ex9_unsafe_lookup(con, name):
    """Exercise 9 (UNSAFE on purpose): look up customers by name by pasting `name` into the SQL with an f-string.
    Return the number of rows found."""
    return len(con.execute(f"SELECT c_custkey FROM customer WHERE c_name = '{name}'").fetchall())


def ex10_attack():
    """Exercise 10: Write a `name` value that makes ex9_unsafe_lookup return EVERY customer (150 000 rows)."""
    return "x' OR '1'='1"


def ex11_safe_lookup(con, name):
    """Exercise 11: Rewrite ex9 safely with a parameter (?). The attack from ex10 must now return 0 rows."""
    return len(con.execute("SELECT c_custkey FROM customer WHERE c_name = ?", [name]).fetchall())


def ex12_safe_order_by(con, column):
    """Exercise 12: Column names can NOT be passed as ? parameters. Return the top 3 customer names ordered by
    `column` (descending), but only allow 'c_acctbal' or 'c_custkey' - raise ValueError for anything else."""
    allowed = {"c_acctbal", "c_custkey"}
    if column not in allowed:
        raise ValueError(f"column not allowed: {column!r}")
    return [r[0] for r in con.execute(f"SELECT c_name FROM customer ORDER BY {column} DESC LIMIT 3").fetchall()]


if __name__ == "__main__":
    con = ex1_connect()
    print("ex2", ex2_count_customers(con))
    print("ex3", ex3_nation_names(con)[:5], "...")
    print("ex4", ex4_orders_in_year(con, 1995))
    print("ex5\n", ex5_segment_df(con))
    print("ex6\n", ex6_pandas_then_sql(con))
    print("ex7\n", ex7_pandas_groupby(con))
    print("ex8", ex8_dataframe_to_table())
    print("ex9 normal  ", ex9_unsafe_lookup(con, "Customer#000000001"))
    print("ex9 attacked", ex9_unsafe_lookup(con, ex10_attack()))
    print("ex11 safe   ", ex11_safe_lookup(con, ex10_attack()))
    print("ex12", ex12_safe_order_by(con, "c_acctbal"))
    try:
        ex12_safe_order_by(con, "c_acctbal; DROP TABLE customer")
    except ValueError as e:
        print("ex12 blocked:", e)
