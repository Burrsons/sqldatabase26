"""Exercises: 17 python_connect_duckdb, 18 pandas_duckdb, 22 sql_injection.

Run from the repo root:   uv run --with duckdb --with pandas python practice/exercises/python_17_18_22.py
(Close other programs that have wholesales.duckdb open first - DuckDB locks the file.)
"""
from pathlib import Path

import duckdb
import pandas as pd

DB = Path(__file__).resolve().parents[2] / "wholesales.duckdb"


# ---------------------------------------------------------------- 17 connect
def ex1_connect():
    """Exercise 1: Open a READ-ONLY connection to wholesales.duckdb and return it."""
    raise NotImplementedError  # your code here


def ex2_count_customers(con):
    """Exercise 2: Return the number of customers as a Python int (use .fetchone())."""
    raise NotImplementedError  # your code here


def ex3_nation_names(con):
    """Exercise 3: Return a Python list of all nation names, sorted A-Z (use .fetchall())."""
    raise NotImplementedError  # your code here


def ex4_orders_in_year(con, year):
    """Exercise 4: Return the number of orders in `year`. Pass the year as a PARAMETER (?), not with an f-string."""
    raise NotImplementedError  # your code here


# ----------------------------------------------------------------- 18 pandas
def ex5_segment_df(con):
    """Exercise 5: Return a pandas DataFrame with c_mktsegment and n_customers per segment (use .df())."""
    raise NotImplementedError  # your code here


def ex6_pandas_then_sql(con):
    """Exercise 6: Load the nation table into a DataFrame `nations`, then use DuckDB SQL ON THAT DATAFRAME
    (refer to it by its variable name) to count nations per n_regionkey. Return the result as a DataFrame."""
    raise NotImplementedError  # your code here


def ex7_pandas_groupby(con):
    """Exercise 7: Get the 1995 orders as a DataFrame and compute the average o_totalprice per o_orderpriority
    with PANDAS (groupby), rounded to 2 decimals. Return a pandas Series indexed by priority."""
    raise NotImplementedError  # your code here


def ex8_dataframe_to_table():
    """Exercise 8: Create a DataFrame with columns name and score (3 rows). In an IN-MEMORY DuckDB connection,
    create a table `scores` from it and return the average score from SQL."""
    raise NotImplementedError  # your code here


# ---------------------------------------------------------- 22 SQL injection
def ex9_unsafe_lookup(con, name):
    """Exercise 9 (UNSAFE on purpose): look up customers by name by pasting `name` into the SQL with an f-string.
    Return the number of rows found."""
    raise NotImplementedError  # your code here


def ex10_attack():
    """Exercise 10: Write a `name` value that makes ex9_unsafe_lookup return EVERY customer (150 000 rows)."""
    raise NotImplementedError  # your code here


def ex11_safe_lookup(con, name):
    """Exercise 11: Rewrite ex9 safely with a parameter (?). The attack from ex10 must now return 0 rows."""
    raise NotImplementedError  # your code here


def ex12_safe_order_by(con, column):
    """Exercise 12: Column names can NOT be passed as ? parameters. Return the top 3 customer names ordered by
    `column` (descending), but only allow 'c_acctbal' or 'c_custkey' - raise ValueError for anything else."""
    raise NotImplementedError  # your code here


EXPECTED = """
ex2  150000
ex3  ['ALGERIA', 'ARGENTINA', 'BRAZIL', 'CANADA', 'CHINA', ...]   (25 names)
ex4  228637   (for 1995)
ex5  5 rows: AUTOMOBILE 29752, BUILDING 30142, FURNITURE 29968, HOUSEHOLD 30189, MACHINERY 29949
ex6  5 rows, every region has n = 5
ex7  1-URGENT 150920.56, 2-HIGH 151526.86, 3-MEDIUM 151343.54, 4-NOT SPECIFIED 150597.69, 5-LOW 151086.98
ex8  8.0
ex9  normal lookup of 'Customer#000000001' -> 1, with the ex10 attack -> 150000
ex11 with the ex10 attack -> 0
ex12 ['Customer#000061453', 'Customer#000069321', 'Customer#000144232'], and a ValueError for anything else
"""


def run(label, fn, *args):
    try:
        print(label, fn(*args))
    except NotImplementedError:
        print(label, "not done yet")


if __name__ == "__main__":
    try:
        con = ex1_connect()
    except NotImplementedError:
        raise SystemExit("Start with ex1_connect()!")
    run("ex2", ex2_count_customers, con)
    run("ex3", ex3_nation_names, con)
    run("ex4", ex4_orders_in_year, con, 1995)
    run("ex5\n", ex5_segment_df, con)
    run("ex6\n", ex6_pandas_then_sql, con)
    run("ex7\n", ex7_pandas_groupby, con)
    run("ex8", ex8_dataframe_to_table)
    run("ex9 normal  ", ex9_unsafe_lookup, con, "Customer#000000001")
    try:
        run("ex9 attacked", ex9_unsafe_lookup, con, ex10_attack())
        run("ex11 safe   ", ex11_safe_lookup, con, ex10_attack())
    except NotImplementedError:
        print("ex10/11 not done yet")
    run("ex12", ex12_safe_order_by, con, "c_acctbal")
    print("\nCompare with:", EXPECTED)
