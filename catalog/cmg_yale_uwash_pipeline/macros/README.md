# Macros

Macros are separated by ownership so study-specific harmonization changes do
not accidentally alter pipeline-wide behavior.

## `pipeline/`

Shared architecture macros. Harmonizers may call and configure these macros but
should not modify, copy, or override them for one dataset.

See [pipeline/README.md](pipeline/README.md) for responsibilities, ownership,
and change requirements.

The core CMG flow is:

1. `pipeline/raw_source_ingestion/` resolves local Parquet inputs.
2. `pipeline/source_selection/` selects snapshots and derives tags/model names.
3. `pipeline/main_stage/` unions source models with normalized column names.
4. `pipeline/int_stage/` applies shared value cleaning once after the union.

## `data_cleaning/`

Harmonizer-facing reusable cleaning expressions that are not required by the
pipeline architecture. Add narrowly scoped, reusable data-cleaning macros here.

For positional text/code extraction with raw-value tracing, see the
[source concept extraction guide](data_cleaning/README.md).

[`normalize_mapping_key`](data_cleaning/normalize_mapping_key.sql) builds a
cleaned join key (lowercase, non-alphanumeric runs to one underscore) for
matching source text to annotation text; apply it to both sides of a join.

[`concept_or_source`](data_cleaning/concept_or_source.sql) is the one place that
decides what a coded STB column holds when no Concept matched: the matched
CURIE, otherwise the first non-blank original value from the columns passed to
it (for example the MapDragon mapped code, then the source text). The unmatched
value stays visible, so the column's dbt tests flag the row for review. Change
the macro to change this for every coded STB column.

[`concept_if_valid`](data_cleaning/concept_if_valid.sql) is its access-stage
counterpart: it keeps a value only when it is a `concept_curie` in the access
Concept table, otherwise NULL, so the access stage holds only joining concepts.

## `ad_hoc/`

Profiling query generators (`profile_*`) and `store_profile`. See
[ad_hoc/docs/profiling_quickstart.md](ad_hoc/docs/profiling_quickstart.md).

## `uri_curie/`

Local URI/CURIE normalization helpers and generic format tests; see
[_macros.yml](uri_curie/_macros.yml) for their contracts.

- `normalize_curie` canonicalizes known vocabulary prefixes.
- `normalize_http_uri` cleans web addresses; `normalize_doi` trims bare DOIs.
- `valid_http_uri` checks websites; `valid_doi_format` checks bare `do_id` values.
- `valid_uri_format` checks full URIs (including non-HTTP schemes and URNs).
- `curie_format` and `uri_or_curie_format` check the corresponding identifier
  shapes without requiring a registered prefix.

Tests validate stored values without normalizing them or silently accepting
blank strings. NULLs are checked separately with `not_null`. Normalizers are
opt-in SQL expressions; tests do not rewrite transformation outputs.
Synthetic regression fixtures belong in ignored `collab/tests/`, not here.

## Macros copied from dbt_pipeline_utils

ACR does not import the `dbt_pipeline_utils` package. The macros it uses
(`pipeline/identifiers/`, `pipeline/warehouse_naming/`, `ad_hoc/`,
`uri_curie/`) are local copies. Each file starts with an
`Originally sourced from dbt_pipeline_utils (...)` note naming its source
file. Call them without a namespace. Keep them in sync with
`dbt-pipeline-utils` by hand.

## Adding a macro

- Put study-specific SQL in a model first.
- Extract a macro only when the behavior is genuinely reusable.
- Use one public macro per file.
- Put it under `pipeline/` only when the pipeline itself depends on it.
- If other pipelines could use it, also add it to `dbt-pipeline-utils`, and
  mark the ACR copy as originally sourced from there.
- Do not give a new macro the same name as an existing macro; dbt macro names
  are global even when files live in different directories.
