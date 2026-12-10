import unittest
import tempfile
from pathlib import Path
from types import SimpleNamespace

import duckdb
from jinja2 import Environment, StrictUndefined


ROOT = Path(__file__).resolve().parents[1] / "cmg_yale_uwash_pipeline"


class AccessPolicyLineageTests(unittest.TestCase):
    def setUp(self):
        self.db = duckdb.connect(":memory:")
        self.env = Environment(undefined=StrictUndefined)
        self.env.globals.update(
            ref=lambda name: name,
            dbt_utils=SimpleNamespace(star=self.star),
            generate_md5_global_id=self.identifier,
            generate_descriptor_for_analysis=self.identifier,
            concept_if_valid=lambda column: column,
        )

    def tearDown(self):
        self.db.close()

    def star(self, relation, relation_alias, **kwargs):
        columns = self.db.execute(f"pragma table_info('{relation}')").fetchall()
        excluded = set(kwargs.get("except", []))
        return ", ".join(
            f'{relation_alias}."{column[1]}"'
            for column in columns
            if column[1] not in excluded
        )

    @staticmethod
    def identifier(prefix, descriptor):
        values = " || '|' || ".join(
            f"coalesce(cast({column} as text), '')" for column in descriptor
        )
        return f"'{prefix}-' || {values}"

    def render(self, path):
        return self.env.from_string((ROOT / path).read_text()).render()

    def build_main_from_raw(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.env.globals.update(
            execute=True,
            adapter=SimpleNamespace(quote=lambda name: '"' + name.replace('"', '""') + '"'),
            snake_case_column_name=lambda name: name,
            run_query=lambda sql: SimpleNamespace(rows=self.db.execute(sql).fetchall()),
            union_enabled_srcs=lambda domain: f"select * from src_{domain}",
        )
        env = self.env.overlay(extensions=["jinja2.ext.do"])
        normalize = env.from_string(
            (ROOT / "macros/pipeline/raw_source_ingestion/normalize_parquet_columns.sql").read_text()
        ).module.normalize_parquet_columns
        for domain in ("sample", "sequencing"):
            path = str(Path(temporary.name) / f"{domain}.parquet")
            self.db.execute(f"copy raw_{domain} to ? (format parquet)", [path])
            projection = normalize(path)
            self.db.execute(
                f"create or replace table src_{domain} as select {projection} "
                "from read_parquet(?) as raw", [path]
            )
            sql = self.render(f"models/cmg/main/cmg_main_{domain}.sql")
            self.db.execute(f"create table cmg_main_{domain} as {sql}")

    def test_sample_and_sequencing_use_dataset_without_a_subject_or_sample(self):
        self.db.execute(
            "create table cmg_main_sample (source_snapshot_id varchar, sample_id varchar, "
            "subject_id varchar, sequencing_center varchar, sample_source varchar)"
        )
        self.db.execute(
            "insert into cmg_main_sample values "
            "('snap', 's1', 'matched', 'center', 'blood'), "
            "('snap', 's2', 'missing', 'center', 'blood'), "
            "('missing-snap', 's3', 'other', 'center', 'blood')"
        )
        self.db.execute(
            "create table cmg_int_subject (source_snapshot_id varchar, subject_id varchar, "
            "subject_gid varchar, subject_id_descriptor varchar, person_gid varchar, "
            "person_id_descriptor varchar, sequencing_center varchar)"
        )
        self.db.execute(
            "insert into cmg_int_subject values "
            "('snap', 'matched', 'subject', 'subject-desc', 'person', 'person-desc', 'center')"
        )
        self.db.execute(
            "create table cmg_int_anvil_dataset (source_snapshot_id varchar, study varchar, "
            "study_gid varchar, study_id_descriptor varchar, access_policy_gid varchar, "
            "access_policy_descriptor varchar, consent_group varchar)"
        )
        self.db.execute(
            "insert into cmg_int_anvil_dataset values "
            "('snap', 'phs1', 'study', 'study-desc', 'policy', 'policy-desc', 'GRU')"
        )
        self.db.execute(
            "create table cmg_int_mapdragon_annotations (source_text varchar, "
            "source_system varchar, mapped_code varchar, concept_curie varchar, "
            "concept_uri_or_curie varchar, concept_display varchar, concept_definition varchar, "
            "vocabulary_prefix varchar, fhir_system varchar)"
        )
        self.db.execute(
            "create table cmg_main_sequencing (source_snapshot_id varchar, sample_id varchar, "
            "sequencing_id varchar, analyte_type varchar, sequencing_assay varchar, "
            "functional_equivalence_standard varchar)"
        )
        self.db.execute(
            "insert into cmg_main_sequencing values "
            "('snap', 's1', 'q1', null, null, null), "
            "('snap', 's2', 'q2', null, null, null), "
            "('snap', 'absent', 'q3', null, null, null), "
            "('missing-snap', 's3', 'q4', null, null, null)"
        )
        for model in ("sample", "sequencing"):
            sql = self.render(f"models/cmg/int/cmg_int_{model}.sql")
            self.db.execute(f"create table cmg_int_{model} as {sql}")

        self.assertEqual(
            self.db.execute(
                "select sample_id, subject_gid, access_policy_gid, study_gid, consent_group, "
                "sample_gid from cmg_int_sample order by sample_id"
            ).fetchall(),
            [
                ("s1", "subject", "policy", "study", "GRU", "sa-matched|s1|GRU"),
                ("s2", None, "policy", "study", "GRU", "sa-missing|s2|GRU"),
                ("s3", None, None, None, None, "sa-other|s3|"),
            ],
        )
        self.assertEqual(
            self.db.execute(
                "select sequencing_id, sample_gid, access_policy_gid, study_gid, consent_group "
                "from cmg_int_sequencing order by sequencing_id"
            ).fetchall(),
            [
                ("q1", "sa-matched|s1|GRU", "policy", "study", "GRU"),
                ("q2", "sa-missing|s2|GRU", "policy", "study", "GRU"),
                ("q3", None, "policy", "study", "GRU"),
                ("q4", "sa-other|s3|", None, None, None),
            ],
        )

    def test_dataset_uses_flattened_registered_identifier(self):
        self.db.execute(
            "create table cmg_main_anvil_dataset (source_snapshot_id varchar, "
            "source_snapshot varchar, registered_identifier varchar, dataset_id varchar, title varchar)"
        )
        self.db.execute(
            "insert into cmg_main_anvil_dataset values "
            "('snap', 'fixture', 'phs000744.v3.p2', 'dataset', 'title'), "
            "('other', 'fixture', 'local-study', 'dataset2', 'title'), "
            "('missing', 'fixture', null, 'dataset3', 'title')"
        )
        self.db.execute(
            "create table consent_mapping_datasets (institution varchar, snapshot_url varchar, "
            "consent_group varchar, data_use_permission_duo_code varchar, "
            "data_use_modifier_duo_codes varchar, disease_limitation varchar)"
        )
        self.env.globals["source"] = lambda schema, name: name
        sql = self.render("models/cmg/int/cmg_int_anvil_dataset.sql")
        self.assertEqual(
            self.db.execute(
                f"select registered_identifier, study from ({sql}) order by dataset_id"
            ).fetchall(),
            [("phs000744.v3.p2", "phs000744"), ("local-study", "local-study"), (None, None)],
        )

    def test_sequencing_join_handles_numeric_source_ids_and_alphanumeric_samples(self):
        self.db.execute(
            "create table raw_sequencing (source_snapshot_id varchar, sample_id bigint, "
            "sequencing_id varchar, analyte_type varchar, sequencing_assay varchar, "
            "functional_equivalence_standard varchar)"
        )
        self.db.execute(
            "insert into raw_sequencing values ('snap', 123, 'q1', null, null, null)"
        )
        self.db.execute(
            "create table raw_sample (source_snapshot_id varchar, sample_id varchar)"
        )
        self.db.execute(
            "insert into raw_sample values ('snap', '123'), ('snap', 'YCMG7496-058')"
        )
        self.build_main_from_raw()
        self.db.execute(
            "create table cmg_int_sample as select *, sample_id as sample_gid, "
            "null::varchar as sample_id_descriptor, null::varchar as subject_id, "
            "null::varchar as subject_gid, null::varchar as subject_id_descriptor, "
            "null::varchar as person_gid, null::varchar as person_id_descriptor, "
            "null::varchar as sequencing_center from cmg_main_sample"
        )
        self.db.execute(
            "create table cmg_int_anvil_dataset (source_snapshot_id varchar, study varchar, "
            "study_gid varchar, study_id_descriptor varchar, access_policy_gid varchar, "
            "access_policy_descriptor varchar, consent_group varchar)"
        )
        self.db.execute(
            "create table cmg_int_mapdragon_annotations (source_text varchar, "
            "source_system varchar, mapped_code varchar, concept_curie varchar, "
            "concept_display varchar, concept_definition varchar, vocabulary_prefix varchar, "
            "fhir_system varchar, concept_uri_or_curie varchar)"
        )
        sql = self.render("models/cmg/int/cmg_int_sequencing.sql")
        self.assertEqual(
            self.db.execute(f"select sample_id, sample_gid from ({sql})").fetchall(),
            [("123", "123")],
        )
        self.assertEqual(
            self.db.execute("select sample_id from cmg_main_sample order by sample_id").fetchall(),
            [("123",), ("YCMG7496-058",)],
        )
        self.db.execute("drop table cmg_int_sample")
        self.db.execute("drop table cmg_main_sample")
        self.db.execute("drop table cmg_main_sequencing")
        self.db.execute("drop table raw_sample")
        self.db.execute(
            "create table raw_sample (source_snapshot_id varchar, sample_id bigint)"
        )
        self.db.execute("insert into raw_sample values ('snap', 123)")
        self.db.execute("alter table raw_sequencing alter sample_id type varchar")
        self.db.execute(
            "insert into raw_sequencing values "
            "('snap', 'YCMG7496-058', 'q2', null, null, null), "
            "('snap', '00123', 'q3', null, null, null)"
        )
        self.build_main_from_raw()
        self.db.execute(
            "create table cmg_int_sample as select *, sample_id as sample_gid, "
            "null::varchar as sample_id_descriptor, null::varchar as subject_id, "
            "null::varchar as subject_gid, null::varchar as subject_id_descriptor, "
            "null::varchar as person_gid, null::varchar as person_id_descriptor, "
            "null::varchar as sequencing_center from cmg_main_sample"
        )
        self.assertEqual(
            self.db.execute(
                f"select sample_id, sample_gid from ({sql}) order by sequencing_id"
            ).fetchall(),
            [("123", "123"), ("YCMG7496-058", None), ("00123", None)],
        )
        self.db.execute("delete from cmg_main_sequencing")
        self.assertEqual(self.db.execute(sql).fetchall(), [])

if __name__ == "__main__":
    unittest.main()
