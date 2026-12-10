import json
import os
import shutil
import subprocess
import unittest
from pathlib import Path

import yaml


ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT / "cmg_yale_uwash_pipeline"
RUNNER = ROOT / "scripts" / "cmg_run_consent_segments.sh"


class ConsentSegmentRunnerTests(unittest.TestCase):
    def test_lists_each_configured_consent_once_with_its_schema(self):
        project = yaml.safe_load((PROJECT / "dbt_project.yml").read_text())
        groups = {}
        for config in project["vars"]["tdr_parquet_sources"].values():
            groups.setdefault(config["consent"], []).append(config["site"])
        result = subprocess.run(
            ["bash", str(RUNNER), "--list"],
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )
        lines = result.stdout.splitlines()
        self.assertEqual(len(lines), len(groups))
        for consent, sites in groups.items():
            site_scope = "_".join(
                dict.fromkeys(site.removeprefix("cmg_") for site in sites)
            )
            self.assertIn(f"{consent} ", result.stdout)
            self.assertIn(f"cmg_{site_scope}_{consent}_dev", result.stdout)
            self.assertIn(f"cmg_{site_scope}_{consent}_cam", result.stdout)

    def test_dry_run_selects_one_consent_and_preserves_full_schema_sources(self):
        sources = yaml.safe_load((PROJECT / "dbt_project.yml").read_text())[
            "vars"
        ]["tdr_parquet_sources"]
        selected = [
            name for name, config in sources.items() if config["consent"] == "gru"
        ]
        result = subprocess.run(
            ["bash", str(RUNNER), "--consent", "gru", "--dry-run"],
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )
        self.assertIn(
            f"sites=yale,uwash consent=gru schema=cmg_yale_uwash_gru_dev "
            "access_schema=cmg_yale_uwash_gru_cam",
            result.stdout,
        )
        self.assertIn(f"sources={len(selected)}", result.stdout)
        self.assertIn("--select +tag:stb tag:access", result.stdout)
        vars_line = next(
            line for line in result.stdout.splitlines() if line.startswith("  vars=")
        )
        run_vars = json.loads(vars_line.removeprefix("  vars="))
        self.assertEqual(run_vars["unioned_srcs"], list(sources))
        self.assertNotIn("enabled_srcs", run_vars)
        self.assertEqual(run_vars["site_filters"], ["cmg_yale", "cmg_uwash"])
        self.assertEqual(run_vars["consent_filters"], ["gru"])
        self.assertEqual(run_vars["pipeline_schema"], "cmg_yale_uwash_gru_dev")
        self.assertEqual(run_vars["access_schema"], "cmg_yale_uwash_gru_cam")

    def test_yale_only_uses_yale_pipeline_and_access_schemas(self):
        result = subprocess.run(
            ["bash", str(RUNNER), "--site", "yale", "--consent", "gru", "--dry-run"],
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )
        self.assertIn(
            "sites=yale consent=gru schema=cmg_yale_gru_dev "
            "access_schema=cmg_yale_gru_cam sources=1",
            result.stdout,
        )
        vars_line = next(
            line for line in result.stdout.splitlines() if line.startswith("  vars=")
        )
        run_vars = json.loads(vars_line.removeprefix("  vars="))
        self.assertEqual(run_vars["site_filters"], ["cmg_yale"])
        self.assertEqual(run_vars["access_schema"], "cmg_yale_gru_cam")

    def test_table_count_analysis_accepts_multiple_schemas(self):
        result = subprocess.run(
            [
                "bash",
                str(RUNNER),
                "--site",
                "yale",
                "--consent",
                "gru",
                "--count-schema",
                "cmg_yale_gru_dev",
                "--count-schema",
                "cmg_yale_gru_cam",
                "--dry-run",
            ],
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )
        self.assertIn("run-operation count_schema_tables", result.stdout)
        self.assertIn(
            'count args={"schemas":["cmg_yale_gru_dev","cmg_yale_gru_cam"],'
            '"output_schema":"cmg_yale_gru_dev"}',
            result.stdout,
        )

    def test_table_count_analysis_cannot_be_combined_with_list_mode(self):
        result = subprocess.run(
            [
                "bash",
                str(RUNNER),
                "--list",
                "--count-schema",
                "cmg_yale_gru_dev",
            ],
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        self.assertEqual(result.returncode, 2)
        self.assertIn("--count-schema cannot be combined with --list", result.stderr)

    def test_each_consent_run_stores_its_dev_and_cam_counts_in_its_own_dev_schema(self):
        result = subprocess.run(
            [
                "bash", str(RUNNER), "--site", "yale", "--consent", "gru",
                "--consent", "ds_rd", "--dry-run",
            ],
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )
        count_args = [
            json.loads(line.removeprefix("  count args="))
            for line in result.stdout.splitlines() if line.startswith("  count args=")
        ]
        self.assertEqual(
            count_args,
            [
                {
                    "schemas": [f"cmg_yale_{consent}_dev", f"cmg_yale_{consent}_cam"],
                    "output_schema": f"cmg_yale_{consent}_dev",
                }
                for consent in ("gru", "ds_rd")
            ],
        )

    def test_count_operations_run_after_each_successful_build(self):
        result = subprocess.run(
            [
                "bash", str(RUNNER), "--site", "yale",
                "--consent", "gru", "--consent", "ds_rd",
            ],
            env={**os.environ, "DBT_BIN": shutil.which("echo")},
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )
        commands = [
            line for line in result.stdout.splitlines()
            if line.startswith(("build --profiles-dir", "run-operation count_schema_tables"))
        ]
        self.assertEqual([line.split()[0] for line in commands], [
            "build", "run-operation", "build", "run-operation",
        ])
        self.assertIn('"output_schema":"cmg_yale_gru_dev"', commands[1])
        self.assertIn('"output_schema":"cmg_yale_ds_rd_dev"', commands[3])


if __name__ == "__main__":
    unittest.main()
