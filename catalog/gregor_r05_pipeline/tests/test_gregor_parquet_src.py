import re
import tempfile
import unittest
from pathlib import Path
from string import Template
from types import SimpleNamespace

import duckdb
import yaml
from jinja2 import Environment, StrictUndefined


PROJECT = Path(__file__).resolve().parents[1]
SRC = PROJECT / "models/gregor_r05_cam_e4b8b20/src"
MACROS = PROJECT / "macros/pipeline/raw_source_ingestion"


class MacroReturn(Exception):
    def __init__(self, value):
        self.value = value


def macro_return(value):
    raise MacroReturn(value)


def call_macro(macro, *args, **kwargs):
    try:
        return macro(*args, **kwargs)
    except MacroReturn as result:
        return result.value


class GregorParquetSourceTests(unittest.TestCase):
    def test_source_enablement_handles_empty_and_disabled_tables(self):
        variables = {"disabled_src_tables": None}
        env = Environment(undefined=StrictUndefined, extensions=["jinja2.ext.do"])
        env.globals.update(
            var=lambda name, default=None: variables.get(name, default),
            unioned_srcs=lambda: ["gr05_gru"],
            parquet_snapshot_config=lambda name: {"site": "gr05", "consent": "gru"},
        )
        env.globals["return"] = macro_return
        path = PROJECT / "macros/pipeline/source_selection/src_enabled.sql"
        macro = env.from_string(path.read_text()).module.src_enabled
        self.assertTrue(call_macro(macro, "gr05_gru", "participant"))
        variables["disabled_src_tables"] = ["gr05_gru.participant"]
        self.assertFalse(call_macro(macro, "gr05_gru", "participant"))

    def test_generated_model_reads_and_normalizes_parquet(self):
        with tempfile.TemporaryDirectory(prefix="parquet '$ ") as temp:
            root = Path(temp)
            con = duckdb.connect(":memory:")
            con.execute(
                'copy (select \'00012\' as "Participant ID", [\'a\', \'b\'] as "Values") '
                "to ? (format parquet)",
                [str(root / "people-000.parquet")],
            )
            config = {
                "site": "gr05",
                "consent": "gru",
                "snapshot_id": "test-snapshot",
                "root": str(root),
                "path": "{table}-*.parquet",
                "table_names": {"participant": "people"},
                "column_renames": {"participant": {"Participant ID": "participant_key"}},
            }
            variables = {"parquet_sources": {"gr05_gru": config}, "parquet_root": ""}
            tables = yaml.safe_load((SRC / "_docs/_gr05_sources.yml").read_text())["sources"][0]["tables"]
            source = next(table for table in tables if table["name"] == "gr05_gru_participant")
            env = Environment(undefined=StrictUndefined, extensions=["jinja2.ext.do"])
            env.globals.update(
                var=lambda name, default=None: variables.get(name, default),
                env_var=lambda name: "/tmp",
                parquet_snapshot_config=lambda name: variables["parquet_sources"][name],
                parquet_snapshot_id=lambda name: variables["parquet_sources"][name]["snapshot_id"],
                src_enabled=lambda *args: True,
                src_tags=lambda *args: [],
                config=lambda **kwargs: "",
                modules=SimpleNamespace(re=re),
                adapter=SimpleNamespace(quote=lambda s: '"' + s.replace('"', '""') + '"'),
                execute=True,
                run_query=lambda sql: SimpleNamespace(rows=con.execute(sql).fetchall()),
            )
            env.globals["return"] = macro_return
            for name in ("parquet_root", "parquet_snapshot_path",
                         "snake_case_column_name", "normalize_parquet_columns"):
                macro = getattr(env.from_string((MACROS / f"{name}.sql").read_text()).module, name)
                env.globals[name] = lambda *a, _macro=macro, **kw: call_macro(_macro, *a, **kw)

            identifier = env.from_string(source["identifier"]).render()
            location = env.from_string(source["meta"]["external_location"]).render()
            relation = Template(location).substitute(identifier=identifier)
            env.globals["source"] = lambda *args: relation
            sql = env.from_string((SRC / "gr05_src_gru_participant.sql").read_text()).render()
            result = con.execute(sql)
            self.assertEqual(
                [item[0] for item in result.description],
                ["participant_key", "values", "source_snapshot", "source_snapshot_id"],
            )
            self.assertEqual(result.fetchall(), [("00012", "a,b", "gr05_gru", "test-snapshot")])
            con.close()


if __name__ == "__main__":
    unittest.main()
