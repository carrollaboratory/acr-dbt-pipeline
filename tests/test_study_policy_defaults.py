import hashlib
import unittest
from pathlib import Path

import duckdb
from jinja2 import Environment, StrictUndefined


MODEL = (
    Path(__file__).resolve().parents[1]
    / "cmg_yale_uwash_pipeline/models/cmg/int/cmg_int_access_policy.sql"
)


def policy_id(study, consent):
    digest = hashlib.md5(f"{study}|{consent}".encode()).hexdigest()
    return f"co-{digest}"


class StudyPolicyDefaultsTests(unittest.TestCase):
    def setUp(self):
        self.db = duckdb.connect(":memory:")
        self.db.execute(
            "create table cmg_int_anvil_dataset (access_policy_gid varchar, "
            "access_policy_descriptor varchar, study varchar, consent_group varchar, "
            "data_use_permission_duo_code varchar, disease_limitation varchar, snapshot_url varchar)"
        )
        self.db.execute(
            "create table consent_mapping_datasets (snapshot_url varchar, "
            "disease_shortcode varchar, mesh_ids varchar)"
        )
        self.db.execute(
            "create table cmg_int_concept_metadata (source_concept varchar, concept_curie varchar)"
        )
        self.db.execute(
            "insert into cmg_int_concept_metadata values "
            "('DUO:0000042', 'DUO:0000042'), ('DUO:0000006', 'DUO:0000006')"
        )
        seed = MODEL.parents[3] / "seeds/study_policy_defaults.csv"
        self.db.execute(
            "create table study_policy_defaults as select * from read_csv(?, all_varchar = true)",
            [str(seed)],
        )
        env = Environment(undefined=StrictUndefined)
        env.globals.update(
            ref=lambda name: name,
            source=lambda schema, name: name,
            generate_md5_global_id=lambda prefix, descriptor: (
                f"'{prefix}-' || md5(" + " || '|' || ".join(descriptor) + ")"
            ),
            generate_descriptor_for_analysis=lambda prefix, descriptor, labels=None: (
                f"'{prefix}-[' || " + " || '|' || ".join(descriptor) + " || ']'"
            ),
        )
        self.env = env
        self.sql = env.from_string(MODEL.read_text()).render()

    def tearDown(self):
        self.db.close()

    def test_subset_has_study_policies_and_preserves_dataset_policy(self):
        hmb_id = policy_id("phs000744", "HMB-GSO")
        self.db.execute(
            "insert into cmg_int_anvil_dataset values (?, ?, ?, ?, ?, ?, ?)",
            [hmb_id, "dataset descriptor", "phs000744", "HMB-GSO", "DUO:0000006", None, "snap"],
        )
        self.db.execute("insert into consent_mapping_datasets values ('snap', null, null)")
        rows = self.db.execute(
            f"select study, consent_group, access_policy_gid, data_use_permission_concept_curie "
            f"from ({self.sql}) order by study, consent_group"
        ).fetchall()
        self.assertEqual(
            rows,
            [
                ("phs000693", "GRU", policy_id("phs000693", "GRU"), "DUO:0000042"),
                ("phs000744", "GRU", policy_id("phs000744", "GRU"), "DUO:0000042"),
                ("phs000744", "HMB-GSO", hmb_id, "DUO:0000006"),
            ],
        )
        self.db.execute(f"create table cmg_int_access_policy as {self.sql}")
        self.db.execute(
            "create table cmg_src_study (registered_identifier varchar, consent_group varchar, "
            "parent_study varchar, study_title varchar, study_code varchar, "
            "study_short_name varchar, program varchar, study_description varchar, "
            "website varchar, acknowledgements varchar, citation_statement varchar)"
        )
        self.db.execute(
            "insert into cmg_src_study (registered_identifier, consent_group) values "
            "('phs000693', 'GRU'), ('phs000744', 'GRU')"
        )
        study_model = MODEL.with_name("cmg_int_study.sql")
        study_sql = self.env.from_string(study_model.read_text()).render()
        study_policies = self.db.execute(
            f"select study, access_policy_gid from ({study_sql}) order by study"
        ).fetchall()
        self.assertEqual(
            study_policies,
            [
                ("phs000693", policy_id("phs000693", "GRU")),
                ("phs000744", policy_id("phs000744", "GRU")),
            ],
        )

    def test_existing_gru_policy_is_not_duplicated_or_replaced(self):
        gru_id = policy_id("phs000744", "GRU")
        self.db.execute(
            "insert into cmg_int_anvil_dataset values (?, ?, ?, ?, ?, ?, ?)",
            [gru_id, "existing descriptor", "phs000744", "GRU", "DUO:0000042", None, "snap"],
        )
        self.db.execute("insert into consent_mapping_datasets values ('snap', null, null)")
        rows = self.db.execute(
            f"select access_policy_gid, access_policy_descriptor from ({self.sql}) "
            "where study = 'phs000744' and consent_group = 'GRU'"
        ).fetchall()
        self.assertEqual(rows, [(gru_id, "existing descriptor")])

    def test_additional_seed_policy_is_used(self):
        self.db.execute(
            "insert into study_policy_defaults values ('phs000999', 'GRU', 'DUO:0000042')"
        )
        rows = self.db.execute(
            f"select access_policy_gid, data_use_permission_concept_curie from ({self.sql}) "
            "where study = 'phs000999' and consent_group = 'GRU'"
        ).fetchall()
        self.assertEqual(rows, [(policy_id("phs000999", "GRU"), "DUO:0000042")])


if __name__ == "__main__":
    unittest.main()
