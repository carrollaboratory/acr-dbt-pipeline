# CMG Parquet source pipeline

This dbt project reads local TDR snapshot exports as Parquet files with
DuckDB. It does not connect to BigQuery or Google Cloud Storage.

## Source configuration

Parquet sources are configured in `dbt_project.yml`. `vars.tdr_parquet_root`
holds the shared location of the exports, and `vars.tdr_parquet_sources` holds
one entry per snapshot. A snapshot can set its own `root` when its export lives
outside the shared root:

```yaml
tdr_parquet_root: "/home/rstudio/pipelines/data/cmg_harmonization_2026"

tdr_parquet_sources:
  cmg_yale_gru:
    root: "~/pipelines/data/yale"
    path: "ANVIL_CMG_Yale_GRU_20221020_ANV5_202507091800/{table}-*.parquet"
    snapshot_id: "d3caa579-e6f0-458e-859b-008d89af0b48"
  cmg_uwash_gru_irb:
    root: "~/pipelines/data/uwash"
    path: "ANVIL_CMG_UWash_GRU_IRB_20250224_ANV5_202502241723/{table}-*.parquet"
    snapshot_id: "3c279159-bd0e-4df9-bcea-9640e49a694b"
```

All 58 CMG snapshots (9 Yale, 10 UWash, and 39 Broad ANV6) are
configured. Yale and UWash logical names represent their consent groups. Broad
logical names represent the study, sequencing strategy, and consent suffix
from the snapshot name (for example, `ANVIL_CMG_Broad_Blood_Gazda_WES_...`
becomes `cmg_broad_blood_gazda_wes`).

To use another local directory, override the root:

```bash
dbt run \
  --profiles-dir . \
  --vars '{"tdr_parquet_root": "/path/to/cmg_harmonization_2026"}'
```

Each source path is relative to its configured `root` (or
`tdr_parquet_root` when `root` is omitted) and must include `{table}` so one
relation resolves to exactly one table's shards. Yale, UWash, and Broad exports
use a snapshot-directory layout:

```text
~/pipelines/data/uwash/ANVIL_CMG_UWash_GRU_IRB_20250224_ANV5_202502241723/workspace_attributes-000000000000.parquet
```

Enrichment CSV sources use the absolute directory
`/home/rstudio/pipelines/data/cmg_yale_uwash/enrichment`.

## Runtime

The DuckDB profile is in `profiles.yml`. Parquet reading is built into DuckDB,
so no DuckDB extensions need to be installed. `DBT_DUCKDB_PATH` remains an
optional output-database setting; it is not a source-data credential.

Run from the dbt project directory:

```bash
dbt deps
dbt debug --profiles-dir .
dbt parse --profiles-dir .
dbt compile --profiles-dir . --select cmg_yale_src_gru_anvil_dataset
dbt run --profiles-dir . --select cmg_yale_src_gru_anvil_dataset
dbt test --profiles-dir . --select cmg_yale_src_gru_anvil_dataset
```

The first source model is
`cmg_yale_src_gru_anvil_dataset.sql`. It reads the configured
`cmg_yale_gru` Parquet path with DuckDB `read_parquet`, normalizes column names
and values, and records the configured snapshot ID as provenance.

## Column normalization

`normalize_parquet_columns` introspects the Parquet file, normalizes column
names to lower snake case, and casts every SRC column to varchar. Lists and
arrays become comma-separated text; empty and NULL lists produce NULL.
Text identifiers retain leading zeros. Numeric values use DuckDB's string
representation; formatting already lost in the Parquet export cannot be
recovered. Shared value cleaning happens in INT, not in this projection.

`acr_clean_text` is installed into the DuckDB database by the `on-run-start`
hook, so the cleaning rule is defined once rather than repeated per column.


## CMG source models

Each of the 9 Yale, 10 UWash, and 39 Broad ANV6 snapshots has a source model
for all seven exported tables, named `cmg_<site>_src_<source>_<table>`:

```text
anvil_dataset  family  file_inventory  sample  sequencing  subject  workspace_attributes
```

To run every configured consent group into its own schema, use the pipeline
runner from the dbt project directory. It derives selected snapshots and schemas
from the configured site and consent metadata, so no configuration file needs
to be edited between runs:

```bash
scripts/cmg_run_consent_segments.sh --list
scripts/cmg_run_consent_segments.sh --site yale
scripts/cmg_run_consent_segments.sh --site yale --consent ds_rd
scripts/cmg_run_consent_segments.sh --site yale --site uwash --consent gru
scripts/cmg_run_consent_segments.sh
```

The final command runs every configured site/consent combination. A run for
Yale GRU writes pipeline models to `cmg_yale_gru_dev` and access models to
`cmg_yale_gru_cam`; selecting both Yale and UWash for GRU uses
`cmg_yale_uwash_gru_dev` and `cmg_yale_uwash_gru_cam`. `--consent` can be
repeated to run multiple consent groups separately. Add `--dry-run` to print
the dbt commands without running them. Use `--profile`, `--target`, and
`--profiles-dir` to select another dbt connection while keeping this project.
After each successful build, counts for that run's dev and cam base tables
are saved in the run's dev schema as `schema_table_counts`. For example:

```sql
select *
from cmg_yale_gru_dev.schema_table_counts
order by schema_name, table_name;
```

The counts are printed as `schema_name`, `table_name`, and `row_count`.
Each run replaces its stored counts and excludes the results table itself.
Add `--count-schema NAME` once or multiple times to include extra schemas in
each run's counts.
`--dry-run` also prints the count operation without executing it.

## Main-stage unions

The main stage contains one `union all by name` model for each source domain:

```text
cmg_main_anvil_dataset
cmg_main_family
cmg_main_file_inventory
cmg_main_sample
cmg_main_sequencing
cmg_main_subject
cmg_main_workspace_attributes
```

MAIN receives varchar columns from SRC, including sample identifiers, and
adds missing columns from schema-only `unioned_srcs` as varchar NULLs.
When no selected source provides a domain, MAIN builds an empty table from
the available disabled-source schemas, so downstream models can build empty.
Compilation still fails if no schema is available.

### Early Concept and Vocabulary links

The `tt_concepts` and `tt_vocabulary` tables in the `cmg_sources` source
(defined in `src/_docs/_cmg_sources.yml`) read the term-trawler
exports as supplied. The source also holds the snapshot Parquet exports and
other enrichment CSV files. Select all of its tables with
`--select source:cmg_sources`, or with `source:cmg_sources+` to include their
descendants. The `model_enums` seed is the source of truth for
access-model enum codes, titles, and definitions; those records take precedence
over term-trawler concept metadata. `cmg_int_concepts` combines both sources and
`cmg_int_vocabulary` fills missing vocabulary details from `vocabulary_details`.
STB Concept and Vocabulary project these unified relations.

`cmg_int_concept_metadata` uses `tt_curie_harmonization` to resolve source-code
aliases, then left joins Concept and Vocabulary metadata. It also accepts
canonical Concept keys that are absent from the crosswalk. An exact model-enum
key takes precedence over a crosswalk remapping of that key; when the crosswalk
target is missing, an existing exact source key is used instead.
`cmg_int_mapdragon_annotations` enriches the original MapDragon records before
subject, family, sample, and sequencing transformations use them. Consent DUO
codes, source concept tokens, assertion mappings, and family-relation codes use
the same lookup.

Original code/text values and `*_mapped_code` columns are preserved. The
corresponding `*_concept_curie` columns contain only keys present in
`cmg_int_concepts`; access-model enum labels and definitions come from
`model_enums`, while other concept details come from Term Trawler. URI-or-CURIE
fields use a URI when the vocabulary has an unambiguous template and a CURIE
otherwise. Concept keys and their CURIE-only references remain CURIEs, since
enum values and some Concept references require that stricter format. Where
STB provides source fields, those retain source text or intended source codes.

Non-enumeration defaults are maintained in
[`seeds/vocabulary/hardcoded_concepts.csv`](../../seeds/vocabulary/hardcoded_concepts.csv),
keyed by model variable. Enum defaults are selected from `model_enums` instead
of being duplicated in that seed. `distinct_curie_prefix_list` includes both
seeds, source/mapping codes, consent DUO cells, and the consent file's MeSH ids
(as `mesh:<id>`). Export its `curie,prefix`
columns for Term Trawler after building the seeds and relevant INT models.
Missing or ambiguous defaults and conflicting enum metadata cause explicit
errors.

Unmatched or malformed source codes are **not repaired or discarded**: source
rows remain in INT, metadata is NULL, and no broken Concept link is emitted.
Explicit hardcoded defaults missing from both metadata sources have
identifier-only Concept rows with NULL labels and definitions until metadata is
available. Assertion and family-relationship IDs continue to use original
source keys.

Each main model unions rows from the snapshots in `unioned_srcs` that match the
site and consent filters and export the table. The full `unioned_srcs` list
contributes to schema collection, preserving the complete column set even
when only a subset supplies rows. The runner sets the filters for each consent
group and uses the configured consent value.

## Study models

Study data comes from the `enrichment` source tables `cmg_src_study`,
`cmg_src_study_funding_source`, `cmg_src_study_principal_investigators` and
`cmg_src_study_publication`; they do not depend on the enabled snapshots.

- `cmg_int_study` has one row per study. `study` is the unversioned phs id
  (`registered_identifier` may carry a version such as `phs000744.v3.p2`).
  `cmg_int_anvil_dataset` derives the same `study` value from its
  `registered_identifier`, and `study_gid` hashes it in both, so every version
  maps to one study. `access_policy_gid` is the policy of the study's
  `consent_group` (for example GRU), found in `cmg_int_access_policy`.
  The [study_policy_defaults seed](../../seeds/study_policy_defaults.csv)
  supplies the GRU policies for `phs000693` and `phs000744` when the selected
  datasets do not provide them. Dataset-derived policies take precedence.
  `parent_study` keeps the source name; STB leaves `Study.parent_study` NULL
  because it must be a study key.
- `cmg_int_study_funding_source`, `cmg_int_investigator` and
  `cmg_int_publication` join the file's `study` value (unversioned phs id) to
  `cmg_int_study.study`.
  Unmatched rows keep a NULL `study_gid` (flagged by the INT `not_null` tests)
  and are left out of STB.
- Principal investigators come from the principal investigator file
  (`principal_investigator`, `investigator_institution`, `investigator_title`
  and `investigator_email`). `cmg_int_investigator` has one row per distinct
  combination of study and those four values; every investigator is also a
  study contact because the file has no contact column. Investigator and
  publication keys are minted with the md5 gid macro (`iv`, `pb`) like every
  other key, even though the Access Model currently types `Investigator.id`
  and `Publication.id` as integers. The source `id` column of the publication
  file is not used.
- The access policy key hashes `study` and `consent_group`, so versions of a
  study share one policy; `cmg_stb_accesspolicy` uses the unversioned `study`
  for `data_use_accession`. The consent supplement's modifier cell is split in
  `cmg_int_access_policy_modifier`. The release data dictionary has a single
  `data_use_modifier` column, so `cmg_stb_accesspolicy.data_use_modifier` holds
  the DUO CURIE only for a policy with exactly one matched modifier. For a
  multi-modifier or unmatched cell it keeps the original string, so the
  `accepted_values` test fails and flags it instead of showing no modifier.

## Access models

`models/cmg/cmg_access/` holds the Common Access Model tables, generated from
`utils_resources/data_dictionaries/cam` with
`just -f justfile.acr generate-access-sql` (regenerating overwrites edits).
Each `cmg_access_<table>` model selects from the matching `cmg_stb_<table>`
and is aliased to `<table>` in the database. STB models must supply every CAM
column, so update the STB model first when the CAM changes.

Direct dbt invocations use the configured `pipeline_schema` for models and
seeds, and `access_schema` for access models. The consent runner overrides
both schemas per site/consent group and builds through STB and the separate
access models. Enrichment sources remain external CSV files.

Build the access models with `dbt run --select tag:access`. You can override
their schema for one run:

```bash
dbt run --select tag:access --vars '{"access_schema": "cmg_yale_gru_cam"}'
```

Only the access models use `access_schema`.

The project enables `fail_fast`, so `dbt build` stops on the first model or
test failure, including expected test failures. Use `--no-fail-fast` for a run
that should continue independent work after a failure.

The investigator, publication and hash digest tables and their link tables are
empty on purpose until the CAM keys are reworked; regenerating overwrites them,
so re-apply those 11 models afterwards.

## Disabling tables that were not exported

Not every snapshot exports every table. Because `ref()` resolves at parse time,
a model pointing at a missing Parquet file would break the run. List the absent
`<snapshot>.<table>` pairs in `vars.disabled_src_tables` to drop those models
from the graph and from the main-stage union:

```yaml
disabled_src_tables:
  - cmg_uwash_ds_ep.sequencing
  - cmg_uwash_ds_hfa.file_inventory
```

Disabled models are excluded entirely, so the project still parses. If every
snapshot for a table is disabled, the union raises a compiler error naming the
table rather than emitting invalid SQL.

To add another snapshot, add another entry under `tdr_parquet_sources` and
create models that call `tdr_snapshot_path('<name>', '<table>')`.
