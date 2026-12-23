import unittest
from pathlib import Path
from types import SimpleNamespace

import duckdb
import yaml
from jinja2 import Environment, StrictUndefined


PROJECT = Path(__file__).resolve().parents[1]


class GregorSubjectAssertionTests(unittest.TestCase):
    def test_both_snapshots_normalize_phenotype_subject_id(self):
        project = yaml.safe_load((PROJECT / "dbt_project.yml").read_text())
        for snapshot in ("gr05_gru", "gr05_hmb"):
            with self.subTest(snapshot=snapshot):
                renames = project["vars"]["parquet_sources"][snapshot]["column_renames"]
                self.assertEqual(renames["phenotype"]["participant_id"], "subject_id")

    def test_assertions_join_concepts_and_map_presence(self):
        env = Environment(undefined=StrictUndefined)
        concept_or_source = env.from_string(
            (PROJECT / "macros/data_cleaning/concept_or_source.sql").read_text()
        ).make_module({"dbt": SimpleNamespace(type_string=lambda: "varchar")}).concept_or_source
        env.globals.update(
            ref=lambda name: name,
            config=lambda **kwargs: "",
            concept_or_source=concept_or_source,
            generate_md5_global_id=lambda prefix, descriptor: (
                f"'{prefix}-' || md5(concat_ws('|', {', '.join(descriptor)}))"
            ),
        )
        con = duckdb.connect(":memory:")
        self.addCleanup(con.close)
        con.execute("""
            create table gr05_main_phenotype (
                datarepo_row_id varchar, subject_id varchar,
                source_snapshot varchar, source_snapshot_id varchar,
                phenotype_id varchar, presence varchar, term_id varchar,
                ontology varchar default 'HPO'
            )
        """)
        con.execute("""
            insert into gr05_main_phenotype (
                datarepo_row_id, subject_id, source_snapshot, source_snapshot_id,
                phenotype_id, presence, term_id
            ) values
                ('r1', 'p1', 'gr05_gru', 'snap1', 'ph1', 'Present', 'HP:1'),
                ('r1', 'p1', 'gr05_gru', 'snap1', 'ph1', 'Present', 'HP:1'),
                ('r2', 'p1', 'gr05_gru', 'snap1', 'ph2', 'Absent', 'HP:2'),
                ('r3', 'p1', 'gr05_hmb', 'snap2', 'ph3', null, ' HP:1 '),
                ('r4', 'missing', 'gr05_gru', 'snap1', 'ph4', null, 'HP:2'),
                ('r5', 'p1', 'gr05_gru', 'snap1', 'ph5', 'Unknown', 'HP:2')
        """)
        con.execute("""
            create table gr05_int_subject (
                subject_gid varchar, subject_id varchar, source_snapshot_id varchar,
                source_snapshot varchar, consent_group varchar,
                access_policy_gid varchar, study_gid varchar
            )
        """)
        con.execute("""
            insert into gr05_int_subject values
                ('g1', 'p1', 'snap1', 'gr05_gru', 'gru', 'ap1', 'st1'),
                ('g2', 'p1', 'snap2', 'gr05_hmb', 'hmb', 'ap2', 'st2')
        """)
        con.execute("""
            create table gr05_int_mapdragon_annotations (
                source_system varchar, source_text varchar, mapped_code varchar
            )
        """)
        con.execute("""
            insert into gr05_int_mapdragon_annotations values
                ('GREGoR/presence', 'Present', 'loinc:present'),
                ('GREGoR/presence', 'Absent', 'loinc:absent'),
                ('GREGoR/sex', 'Present', 'wrong')
        """)
        con.execute("""
            create table gr05_int_concepts (
                concept_curie varchar, concept_code varchar, display varchar
            )
        """)
        con.execute("""
            insert into gr05_int_concepts values ('HP:1', '1', 'first concept')
        """)
        model = PROJECT / "models/gregor_r05_cam_e4b8b20/int/gr05_int_subject_assertions.sql"
        sql = env.from_string(model.read_text()).render()
        con.execute("create view gr05_int_subject_assertions as " + sql)
        rows = con.execute(
            "select datarepo_row_id, subject_gid, concept_source, concept_curie, "
            "value_concept_source, ontology, concept_code from gr05_int_subject_assertions "
            "order by datarepo_row_id"
        ).fetchall()
        self.assertEqual(rows, [
            ("r1", "g1", "HP:1", "HP:1", "loinc:present", "HPO", "1"),
            ("r1", "g1", "HP:1", "HP:1", "loinc:present", "HPO", "1"),
            ("r2", "g1", "HP:2", None, "loinc:absent", "HPO", None),
            ("r3", "g2", " HP:1 ", None, None, "HPO", None),
            ("r5", "g1", "HP:2", None, None, "HPO", None),
        ])
        stb = PROJECT / "models/gregor_r05_cam_e4b8b20/stb"
        for name in (
            "gr05_stb_subjectassertion",
            "gr05_stb_subjectassertion_concept",
            "gr05_stb_subjectassertion_value_concept",
        ):
            rendered = env.from_string((stb / f"{name}.sql").read_text()).render()
            con.execute(f"create view {name} as {rendered}")
        self.assertEqual(
            con.execute(
                "select subject_id, concept_source, value_source, access_policy_id, study_id "
                "from gr05_stb_subjectassertion where value_source = 'Absent'"
            ).fetchall(),
            [("g1", "HP:2", "Absent", "ap1", "st1")],
        )
        self.assertEqual(
            con.execute(
                "select distinct value_concept_concept_curie "
                "from gr05_stb_subjectassertion_value_concept order by 1"
            ).fetchall(),
            [("loinc:absent",), ("loinc:present",)],
        )
        self.assertEqual(
            con.execute(
                "select distinct concept_concept_curie from gr05_stb_subjectassertion_concept "
                "order by 1"
            ).fetchall(),
            [("HP:1",), ("HP:2",)],
        )


if __name__ == "__main__":
    unittest.main()
