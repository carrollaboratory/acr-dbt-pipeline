import copy
import re
import unittest
from pathlib import Path
from string import Template
from types import SimpleNamespace

import yaml
from jinja2 import Environment, StrictUndefined


PROJECT = Path(__file__).resolve().parents[1] / "cmg_yale_uwash_pipeline"
SRC = PROJECT / "models" / "cmg" / "src"
MACROS = PROJECT / "macros" / "pipeline" / "raw_source_ingestion"


class MacroReturn(Exception):
    def __init__(self, value):
        self.value = value


def macro_return(value):
    raise MacroReturn(value)


def call_macro(macro, *args):
    try:
        macro(*args)
    except MacroReturn as result:
        return result.value
    raise AssertionError("Macro did not return a value")


class ParquetSourceDefinitionsTests(unittest.TestCase):
    def setUp(self):
        self.variables = yaml.safe_load((PROJECT / "dbt_project.yml").read_text())["vars"]
        sources = yaml.safe_load((SRC / "_docs" / "_cmg_sources.yml").read_text())["sources"]
        self.assertEqual([source["name"] for source in sources], ["cmg_sources"])
        prefixes = tuple(name + "_" for name in self.variables["tdr_parquet_sources"])
        self.tables = {
            table["name"]: table
            for table in sources[0]["tables"]
            if table["name"].startswith(prefixes)
        }
        self.env = Environment(undefined=StrictUndefined)
        self.env.globals.update(
            var=lambda name, default=None: self.variables.get(name, default),
            env_var=lambda name: "/tmp/fake-home" if name == "HOME" else None,
            tdr_snapshot_config=lambda name: self.variables["tdr_parquet_sources"][name],
            exceptions=SimpleNamespace(raise_compiler_error=self.raise_error),
        )
        self.env.globals["return"] = macro_return
        root = self.env.from_string(
            (MACROS / "tdr_parquet_root.sql").read_text()
        ).module.tdr_parquet_root
        self.env.globals["tdr_parquet_root"] = lambda value: call_macro(root, value)
        self.path = self.env.from_string(
            (MACROS / "tdr_snapshot_path.sql").read_text()
        ).module.tdr_snapshot_path

    @staticmethod
    def raise_error(message):
        raise ValueError(message)

    def source_location(self, snapshot, table):
        definition = self.tables[f"{snapshot}_{table}"]
        identifier = self.env.from_string(definition["identifier"]).render()
        meta = definition["meta"]
        self.assertEqual(meta["formatter"], "template")
        location = self.env.from_string(meta["external_location"]).render()
        return Template(location).substitute(identifier=identifier)

    def assert_matches_path_macro(self, snapshot, table):
        path = call_macro(self.path, snapshot, table)
        expected = "read_parquet('" + path.replace("'", "''") + "')"
        self.assertEqual(self.source_location(snapshot, table), expected)

    def test_every_src_model_has_a_matching_source_and_location(self):
        expected = set()
        for path in SRC.glob("*.sql"):
            sql = path.read_text()
            snapshot = re.search(r"set snapshot = '([^']+)'", sql).group(1)
            table = re.search(r"tdr_snapshot_path\(snapshot, '([^']+)'\)", sql).group(1)
            self.assertIn(f"source('cmg_sources', snapshot ~ '_{table}')", sql)
            expected.add(f"{snapshot}_{table}")
            self.assert_matches_path_macro(snapshot, table)
        self.assertEqual(set(self.tables), expected)

    def test_overrides_and_special_path_characters_match_existing_path_resolution(self):
        self.variables = copy.deepcopy(self.variables)
        snapshot = self.variables["tdr_parquet_sources"]["cmg_yale_ds_rared"]
        snapshot["root"] = "~/test's/{data}/$exports/"
        snapshot["path"] = "/snapshot/{table}-*.parquet"
        snapshot["table_names"]["subject"] = "participant's"
        self.assert_matches_path_macro("cmg_yale_ds_rared", "subject")

        snapshot["root"] = ""
        self.variables["tdr_parquet_root"] = "/tmp/default root"
        self.assert_matches_path_macro("cmg_yale_ds_rared", "subject")


if __name__ == "__main__":
    unittest.main()
