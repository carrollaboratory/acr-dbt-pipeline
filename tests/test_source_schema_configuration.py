import unittest
import re
import tempfile
from pathlib import Path
from types import SimpleNamespace

import duckdb
import yaml
from jinja2 import Environment, StrictUndefined


ROOT = Path(__file__).resolve().parents[1] / "cmg_yale_uwash_pipeline"
MACROS = ROOT / "macros" / "pipeline"


class MacroReturn(Exception):
    def __init__(self, value):
        self.value = value


def macro_return(value):
    raise MacroReturn(value)


class SourceSchemaConfigurationTests(unittest.TestCase):
    def setUp(self):
        self.variables = yaml.safe_load((ROOT / "dbt_project.yml").read_text())["vars"]
        self.variables.update(
            unioned_srcs=list(self.variables["tdr_parquet_sources"]),
            site_filters=["cmg_yale", "cmg_uwash"],
            consent_filters=["gru"],
            pipeline_schema="cmg_yale_uwash_gru_dev",
            access_schema="cmg_yale_uwash_gru_cam",
        )
        self.env = Environment(undefined=StrictUndefined, extensions=["jinja2.ext.do"])
        self.env.globals.update(
            var=lambda name, default=None: self.variables.get(name, default),
            target=SimpleNamespace(schema="main"),
            execute=False,
            tdr_parquet_sources=lambda: self.variables["tdr_parquet_sources"],
        )
        self.env.globals["return"] = macro_return
        self.env.globals["exceptions"] = SimpleNamespace(
            raise_compiler_error=self.raise_error
        )

    @staticmethod
    def raise_error(message):
        raise ValueError(message)

    def macro(self, path, name):
        return getattr(self.env.from_string((MACROS / path).read_text()).module, name)

    def call(self, macro, *args):
        try:
            macro(*args)
        except MacroReturn as result:
            return result.value
        self.fail("Macro did not return a value")

    def test_selected_sources_and_all_seven_union_inputs(self):
        self.env.globals["tdr_snapshot_config"] = self.variables["tdr_parquet_sources"].__getitem__
        for name in (
            "unioned_srcs", "src_enabled", "src_tags", "src_model_key", "src_model_name",
        ):
            macro = self.macro(f"source_selection/{name}.sql", name)
            self.env.globals[name] = lambda *args, macro=macro: self.call(macro, *args)
        self.assertEqual(
            self.env.globals["unioned_srcs"](),
            list(self.variables["tdr_parquet_sources"]),
        )
        enabled = self.env.globals["src_enabled"]
        self.env.globals["ref"] = lambda name: name
        union = self.macro("main_stage/union_enabled_srcs.sql", "union_enabled_srcs")
        tables = (
            "anvil_dataset", "family", "file_inventory", "sample", "sequencing",
            "subject", "workspace_attributes",
        )
        selected = [
            name for name in self.variables["tdr_parquet_sources"]
            if enabled(name)
        ]
        self.assertEqual(selected, ["cmg_yale_gru", "cmg_uwash_gru"])
        for table in tables:
            for name in selected:
                self.assertTrue(enabled(name, table), (name, table))
                site = self.variables["tdr_parquet_sources"][name]["site"]
                model = f"{site}_src_gru_{table}.sql"
                self.assertTrue((ROOT / "models" / "cmg" / "src" / model).is_file())
            self.assertEqual(
                union(table).strip(),
                f"select * from cmg_yale_src_gru_{table}\n"
                f"union all by name\nselect * from cmg_uwash_src_gru_{table}",
            )

    def test_project_defaults_work_without_runtime_vars(self):
        self.variables = yaml.safe_load((ROOT / "dbt_project.yml").read_text())["vars"]
        self.env.globals["tdr_snapshot_config"] = self.variables["tdr_parquet_sources"].__getitem__
        for name in ("unioned_srcs", "src_enabled"):
            macro = self.macro(f"source_selection/{name}.sql", name)
            self.env.globals[name] = lambda *args, macro=macro: self.call(macro, *args)
        self.assertEqual(
            self.env.globals["unioned_srcs"](),
            list(self.variables["tdr_parquet_sources"]),
        )
        self.assertTrue(
            all(
                self.env.globals["src_enabled"](name)
                for name in self.variables["tdr_parquet_sources"]
            )
        )
        self.variables["unioned_srcs"] = []
        self.assertEqual(
            self.env.globals["unioned_srcs"](),
            list(self.variables["tdr_parquet_sources"]),
        )

    def test_schema_overrides_and_existing_fallbacks(self):
        generate = self.macro("warehouse_naming/generate_schema_name.sql", "generate_schema_name")
        model = SimpleNamespace(
            resource_type="model", original_file_path="models/cmg/int/example.sql",
            fqn=["cmg_yale_uwash_pipeline", "cmg", "int", "example"],
        )
        access = SimpleNamespace(
            resource_type="model", original_file_path="models/cmg/cmg_access/example.sql",
            fqn=["cmg_yale_uwash_pipeline", "cmg", "cmg_access", "example"],
        )
        seed = SimpleNamespace(resource_type="seed", original_file_path="seeds/example.csv")
        self.assertEqual(self.call(generate, None, model), "cmg_yale_uwash_gru_dev")
        self.assertEqual(self.call(generate, None, seed), "cmg_yale_uwash_gru_dev")
        self.assertEqual(self.call(generate, None, access), "cmg_yale_uwash_gru_cam")
        self.variables.pop("pipeline_schema")
        self.variables.pop("access_schema")
        self.assertEqual(self.call(generate, None, model), "main_cmg")
        self.assertEqual(self.call(generate, None, seed), "main")
        self.assertEqual(self.call(generate, "custom", model), "main_custom")


class MainSchemaTests(unittest.TestCase):
    def setUp(self):
        self.db = duckdb.connect(":memory:")
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.addCleanup(self.db.close)
        self.db.execute("create table active_sample (sample_id varchar, existing varchar)")
        self.db.execute("insert into active_sample values ('selected', 42)")
        self.db.execute(
            "copy (select * from active_sample where false) to ? (format parquet)",
            [str(Path(self.temp.name) / "active_sample.parquet")],
        )
        self.db.execute(
            "copy (select 'inactive' as sample_id, 'not a number' as existing, "
            "'bam-ref' as bam, 'ref' as \"CRAM File\", [1, 2] as tags) to ? (format parquet)",
            [str(Path(self.temp.name) / "disabled_sample.parquet")],
        )
        self.variables = {
            "unioned_srcs": ["active", "disabled"],
            "site_filters": ["active_site"],
            "consent_filters": [],
            "disabled_src_tables": [],
        }
        self.snapshots = {
            "active": {"path": "active_{table}.parquet", "site": "active_site"},
            "disabled": {"path": "disabled_{table}.parquet", "site": "disabled_site"},
        }
        self.env = Environment(undefined=StrictUndefined, extensions=["jinja2.ext.do"])
        self.env.globals.update(
            execute=True,
            var=lambda name, default=None: self.variables.get(name, default),
            src_enabled=lambda name, table: (
                name in self.variables["unioned_srcs"]
                and (
                    not self.variables["site_filters"]
                    or self.snapshots[name]["site"] in self.variables["site_filters"]
                )
                and (
                    not self.variables["consent_filters"]
                    or self.snapshots[name].get("consent")
                    in self.variables["consent_filters"]
                )
                and f"{name}.{table}" not in self.variables.get("disabled_src_tables", [])
            ),
            src_model_name=lambda name, table: f"{name}_{table}",
            ref=lambda name: name,
            adapter=SimpleNamespace(quote=lambda name: '"' + name.replace('"', '""') + '"'),
            tdr_parquet_sources=lambda: self.snapshots,
            tdr_snapshot_config=self.snapshots.__getitem__,
            tdr_parquet_root=lambda root: self.temp.name,
            modules=SimpleNamespace(re=re),
            run_query=lambda sql: SimpleNamespace(rows=self.db.execute(sql).fetchall()),
            exceptions=SimpleNamespace(raise_compiler_error=self.raise_error),
        )
        self.env.globals["return"] = macro_return
        unioned_srcs = self.env.from_string(
            (MACROS / "source_selection" / "unioned_srcs.sql").read_text()
        ).module.unioned_srcs
        self.env.globals["unioned_srcs"] = lambda: self.call(unioned_srcs)
        snapshot_path = self.env.from_string(
            (MACROS / "raw_source_ingestion" / "tdr_snapshot_path.sql").read_text()
        ).module.tdr_snapshot_path
        self.env.globals["tdr_snapshot_path"] = lambda *args: self.call(snapshot_path, *args)
        snake_case = self.env.from_string(
            (MACROS / "raw_source_ingestion" / "snake_case_column_name.sql").read_text()
        ).module.snake_case_column_name
        self.env.globals["snake_case_column_name"] = lambda name: self.call(snake_case, name)
        self.union = self.env.from_string(
            (MACROS / "main_stage" / "union_enabled_srcs.sql").read_text()
        ).module.union_enabled_srcs

    @staticmethod
    def raise_error(message):
        raise ValueError(message)

    @staticmethod
    def call(macro, *args):
        try:
            macro(*args)
        except MacroReturn as result:
            return result.value
        raise AssertionError("Macro did not return a value")

    def test_inactive_schema_adds_varchar_nulls_without_rows(self):
        sql = self.union("sample")
        rows = self.db.execute(sql).fetchall()
        types = {row[0]: row[1] for row in self.db.execute("describe " + sql).fetchall()}
        self.assertEqual(rows, [("selected", "42", None, None, None)])
        self.assertEqual(types, {
            "sample_id": "VARCHAR", "existing": "VARCHAR", "bam": "VARCHAR",
            "cram_file": "VARCHAR", "tags": "VARCHAR",
        })

    def test_skipped_disabled_table_and_missing_export(self):
        self.variables["disabled_src_tables"] = ["disabled.sample"]
        self.assertEqual(self.db.execute(self.union("sample")).fetchall(), [("selected", "42")])
        self.variables["disabled_src_tables"] = []
        self.snapshots["missing"] = {
            "path": "missing_{table}.parquet",
            "site": "other_site",
        }
        self.variables["unioned_srcs"].append("missing")
        with self.assertRaises(duckdb.IOException):
            self.union("sample")

    def test_site_filters_control_rows_without_changing_union_universe(self):
        self.variables["site_filters"] = ["disabled_site"]
        self.assertFalse(self.env.globals["src_enabled"]("active", "sample"))
        self.assertTrue(self.env.globals["src_enabled"]("disabled", "sample"))
        self.assertEqual(self.env.globals["unioned_srcs"](), ["active", "disabled"])
        self.variables["site_filters"] = []
        self.env.globals["execute"] = False
        union = self.env.from_string(
            (MACROS / "main_stage" / "union_enabled_srcs.sql").read_text()
        ).module.union_enabled_srcs
        self.assertEqual(
            union("sample").strip(),
            "select * from active_sample\n"
            "union all by name\nselect * from disabled_sample",
        )

    def test_empty_domain_uses_schema_only_sources_and_provenance(self):
        self.env.globals["src_enabled"] = lambda name, table: False
        union = self.env.from_string(
            (MACROS / "main_stage/union_enabled_srcs.sql").read_text()
        ).module.union_enabled_srcs
        sql = union("sample")
        self.assertEqual(self.db.execute(sql).fetchall(), [])
        columns = dict(
            (row[0], row[1]) for row in self.db.execute("describe " + sql).fetchall()
        )
        self.assertEqual(
            columns,
            dict.fromkeys(
                ["sample_id", "existing", "bam", "cram_file", "tags",
                 "source_snapshot", "source_snapshot_id"], "VARCHAR"
            ),
        )
        excluded = union("sample", ["bam"])
        self.assertEqual(self.db.execute(excluded).fetchall(), [])
        self.assertNotIn("bam", [row[0] for row in self.db.execute("describe " + excluded).fetchall()])
        self.variables["disabled_src_tables"] = ["active.sample", "disabled.sample"]
        with self.assertRaisesRegex(ValueError, "No schema available"):
            union("sample")
        self.env.globals["execute"] = False
        parse_union = self.env.from_string(
            (MACROS / "main_stage/union_enabled_srcs.sql").read_text()
        ).module.union_enabled_srcs
        self.assertEqual(self.db.execute(parse_union("sample")).fetchall(), [])

    def test_exclude_applies_to_inactive_columns(self):
        sql = self.union("sample", ["bam"])
        self.assertEqual(
            self.db.execute(sql).fetchall(), [("selected", "42", None, None)]
        )
        self.assertNotIn("bam", [row[0] for row in self.db.execute("describe " + sql).fetchall()])

    def test_source_casts_all_columns_and_flattens_lists(self):
        path = str(Path(self.temp.name) / "types.parquet")
        self.db.execute(
            "copy (select 123::bigint as \"Sample ID\", true as flag, "
            "12.5::decimal(4,1) as amount, date '2026-12-05' as collected, "
            "['phs000744.v3.p2'] as registered_identifier, [1, 2] as tags, "
            "[]::varchar[] as empty_list, null::varchar[] as null_list, "
            "'00123' as text_id) to ? (format parquet)", [path]
        )
        normalize = self.env.from_string(
            (MACROS / "raw_source_ingestion" / "normalize_parquet_columns.sql").read_text()
        ).module.normalize_parquet_columns
        sql = f"select {normalize(path)} from read_parquet(?) as raw"
        self.assertEqual(
            self.db.execute(sql, [path]).fetchall(),
            [("123", "true", "12.5", "2026-12-05", "phs000744.v3.p2", "1,2", None, None, "00123")],
        )
        self.assertTrue(
            all(row[1] == "VARCHAR" for row in self.db.execute("describe " + sql, [path]).fetchall())
        )

    def test_ds_rared_subject_uses_participant_file_and_column_mapping(self):
        name = "cmg_yale_ds_rared"
        self.snapshots[name] = yaml.safe_load(
            (ROOT / "dbt_project.yml").read_text()
        )["vars"]["tdr_parquet_sources"][name]
        self.variables["unioned_srcs"].append(name)
        self.variables["disabled_src_tables"] = ["disabled.subject"]
        participant_path = Path(self.temp.name) / self.snapshots[name]["path"].replace(
            "{table}-*", "participant-000000000000"
        )
        participant_path.parent.mkdir(parents=True)
        self.db.execute(
            'copy (select \'not-selected\' as participant_id, \'F1\' as family_id) '
            'to ? (format parquet)', [str(participant_path)],
        )
        self.db.execute("create table active_subject (other_id varchar)")
        self.db.execute("insert into active_subject values ('selected')")
        sql = self.union("subject")
        self.assertEqual(self.db.execute(sql).fetchall(), [("selected", None, None)])
        columns = [row[0] for row in self.db.execute("describe " + sql).fetchall()]
        self.assertEqual(columns, ["other_id", "subject_id", "family_id"])

        def source(source_name, table):
            self.assertEqual((source_name, table), ("cmg_sources", f"{name}_subject"))
            return "read_parquet('" + str(participant_path).replace("'", "''") + "')"

        self.env.globals.update(
            config=lambda **kwargs: "",
            source=source,
            src_tags=lambda snapshot: [],
            tdr_snapshot_id=lambda snapshot: "fixture-snapshot",
        )
        self.env.globals["normalize_parquet_columns"] = self.env.from_string(
            (MACROS / "raw_source_ingestion" / "normalize_parquet_columns.sql").read_text()
        ).module.normalize_parquet_columns
        src_sql = self.env.from_string(
            (ROOT / "models/cmg/src/cmg_yale_src_ds_rared_subject.sql").read_text()
        ).render()
        self.assertEqual(
            self.db.execute(src_sql).fetchall(),
            [("not-selected", "F1", name, "fixture-snapshot")],
        )
        self.assertEqual(
            [row[0] for row in self.db.execute("describe " + src_sql).fetchall()],
            ["subject_id", "family_id", "source_snapshot", "source_snapshot_id"],
        )


if __name__ == "__main__":
    unittest.main()
