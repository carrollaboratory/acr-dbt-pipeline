import unittest
from pathlib import Path
from types import SimpleNamespace

import duckdb
from jinja2 import Environment


ROOT = Path(__file__).resolve().parents[1]
MACRO_PATH = ROOT / "cmg_yale_uwash_pipeline" / "macros" / "ad_hoc" / "count_schema_tables.sql"


class MacroReturn(Exception):
    def __init__(self, value):
        self.value = value


def macro_return(value):
    raise MacroReturn(value)


class SchemaTableCountTests(unittest.TestCase):
    def setUp(self):
        self.db = duckdb.connect(":memory:")
        self.addCleanup(self.db.close)
        self.db.execute("create schema counts_one")
        self.db.execute("create schema counts_two")
        self.db.execute("create table counts_one.first_table (id integer)")
        self.db.execute("insert into counts_one.first_table values (1), (2)")
        self.db.execute('create table counts_two."table name" (id integer)')
        self.db.execute('insert into counts_two."table name" values (7)')
        self.db.execute("create view counts_one.not_counted as select 1 as id")
        self.logs = []
        self.env = Environment(extensions=["jinja2.ext.do"])
        self.env.globals.update(
            execute=True,
            target=SimpleNamespace(schema="main"),
            var=lambda name, default=None: "counts_one" if name == "pipeline_schema" else default,
            adapter=SimpleNamespace(
                quote=lambda identifier: '"' + identifier.replace('"', '""') + '"'
            ),
            exceptions=SimpleNamespace(raise_compiler_error=self.raise_error),
            log=lambda message, info=False: self.logs.append(message),
            run_query=self.run_query,
        )
        self.env.globals["return"] = macro_return
        self.macro = self.env.from_string(MACRO_PATH.read_text()).module.count_schema_tables

    @staticmethod
    def raise_error(message):
        raise ValueError(message)

    def run_query(self, sql):
        return SimpleNamespace(rows=self.db.execute(sql).fetchall())

    def call(self, schemas, **kwargs):
        try:
            self.macro(schemas, **kwargs)
        except MacroReturn as result:
            return result.value
        self.fail("Macro did not return a value")

    def test_counts_base_tables_for_one_or_multiple_schemas(self):
        self.assertEqual(self.call("counts_one"), [("counts_one", "first_table", 2)])
        self.assertEqual(
            self.call(["counts_two", "counts_one"]),
            [
                ("counts_one", "first_table", 2),
                ("counts_two", "table name", 1),
            ],
        )
        self.assertTrue(any("schema_name" in message for message in self.logs))

    def test_missing_schema_reports_no_tables_without_failing(self):
        self.assertEqual(self.call("not_created"), [])
        self.assertTrue(any("No base tables found" in message for message in self.logs))

    def test_rejects_empty_or_invalid_schema_arguments(self):
        for schemas in ([], "", [""], [3]):
            with self.subTest(schemas=schemas):
                with self.assertRaises(ValueError):
                    self.call(schemas)

    def test_persists_latest_counts_and_excludes_its_own_table(self):
        self.call(["counts_two", "counts_one"])
        self.db.execute("insert into counts_one.first_table values (3)")
        expected = [
            ("counts_one", "first_table", 3),
            ("counts_two", "table name", 1),
        ]
        self.assertEqual(self.call(["counts_two", "counts_one"]), expected)
        self.assertEqual(
            self.db.execute(
                "select * from counts_one.schema_table_counts order by schema_name, table_name"
            ).fetchall(),
            expected,
        )
        self.assertTrue(any("Table counts saved to:" in log for log in self.logs))

    def test_custom_destination_quotes_names_and_creates_schema(self):
        self.db.execute(
            """create table counts_one."table,with""quotes" as select 1 as id"""
        )
        rows = self.call("counts_one", output_schema='report"schema', output_table="table'counts")
        self.assertEqual(
            self.db.execute(
                """select * from "report""schema"."table'counts" order by schema_name, table_name"""
            ).fetchall(),
            rows,
        )
        self.assertIn(("counts_one", 'table,with"quotes', 1), rows)

    def test_empty_results_replace_previous_counts_with_typed_empty_table(self):
        self.call("counts_one")
        self.assertEqual(self.call("not_created"), [])
        self.assertEqual(
            self.db.execute("select * from counts_one.schema_table_counts").fetchall(), []
        )
        self.assertEqual(
            [(row[0], row[1]) for row in self.db.execute(
                "describe counts_one.schema_table_counts"
            ).fetchall()],
            [("schema_name", "VARCHAR"), ("table_name", "VARCHAR"), ("row_count", "BIGINT")],
        )


if __name__ == "__main__":
    unittest.main()
