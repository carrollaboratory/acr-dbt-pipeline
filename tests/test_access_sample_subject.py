import unittest
from pathlib import Path

import duckdb
from jinja2 import Environment, StrictUndefined


ACCESS = (
    Path(__file__).resolve().parents[1]
    / "cmg_yale_uwash_pipeline/models/cmg/cmg_access"
)


class AccessSampleSubjectTests(unittest.TestCase):
    def test_samples_and_links_exclude_missing_subjects(self):
        db = duckdb.connect(":memory:")
        self.addCleanup(db.close)
        env = Environment(undefined=StrictUndefined)
        env.globals.update(
            ref=lambda name: name,
            concept_if_valid=lambda column: column,
        )

        db.execute(
            "create table cmg_stb_sample (sample_id varchar, "
            "biospecimen_collection_id varchar, parent_sample_id varchar, "
            "sample_type varchar, subject_id varchar, availability_status varchar, "
            "quantity_number varchar, quantity_unit varchar, access_policy_id varchar, "
            "study_id varchar)"
        )
        db.execute(
            "insert into cmg_stb_sample (sample_id, subject_id) values "
            "('valid', 'subject'), ('orphan', null)"
        )
        sample_sql = env.from_string((ACCESS / "cmg_access_sample.sql").read_text()).render()
        db.execute(f"create table cmg_access_sample as {sample_sql}")
        self.assertEqual(
            db.execute("select sample_id, subject_id from cmg_access_sample").fetchall(),
            [("valid", "subject")],
        )

        for model, first_column, sample_column in (
            ("sample_external_id", "external_id", "sample_sample_id"),
            ("assay_sample_id", "assay_assay_id", "sample_id_sample_id"),
            ("file_sample_id", "file_file_id", "sample_id_sample_id"),
        ):
            with self.subTest(model=model):
                db.execute(
                    f"create table cmg_stb_{model} "
                    f"({first_column} varchar, {sample_column} varchar)"
                )
                db.execute(
                    f"insert into cmg_stb_{model} values "
                    "('valid-link', 'valid'), ('orphan-link', 'orphan'), "
                    "('missing-link', 'absent'), ('null-link', null)"
                )
                sql = env.from_string(
                    (ACCESS / f"cmg_access_{model}.sql").read_text()
                ).render()
                self.assertEqual(
                    db.execute(f"select {first_column}, {sample_column} from ({sql})").fetchall(),
                    [("valid-link", "valid")],
                )


if __name__ == "__main__":
    unittest.main()
