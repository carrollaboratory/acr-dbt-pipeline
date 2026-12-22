# Raw source ingestion

Architecture-owned macros for resolving local TDR Parquet exports.

Harmonizers should:

- configure snapshots under `vars.tdr_parquet_sources`, optionally setting a
  per-snapshot `root` when its files are outside `vars.tdr_parquet_root`;
- declare snapshot tables under `cmg_sources` in `models/cmg/src/_docs/_cmg_sources.yml`;
  SRC models reference these dbt sources, whose locations use the configuration above;
- list every harmonized snapshot in `vars.unioned_srcs` (empty or omitted
  defaults to all configured snapshots); optional site and consent filters
  determine which listed snapshots provide rows;
- skip snapshot/table pairs with no exported Parquet file through
  `vars.disabled_src_tables` (entries look like `cmg_uwash_ds_ep.sequencing`);
- use `normalize_parquet_columns()` in a `src` model to produce lower snake-case
  column names and varchar values from the Parquet schema;
- pass a `rename_map` only when a source column needs an explicit naming override.

Do not add study-specific value cleaning here. Source models align names and
types; shared value cleaning belongs to the `int` stage.

`normalize_parquet_columns(path, source_alias='raw')` reads names from the
Parquet schema (not from the CTE) and emits qualified aliases in source order.
It converts names like `PrincipalInvestigator` and `Dataset ID` to
`principal_investigator` and `dataset_id`. Use `rename_map` only for an explicit
semantic override; collisions fail instead of silently merging names.

Every projected column is cast to varchar. Lists and arrays are flattened to
comma-separated text before casting; empty and NULL lists produce NULL.

Snapshots can map logical table names to export names with `table_names`,
for example `subject: participant`. `tdr_snapshot_path()` applies this mapping.
Per-table `column_renames` maps exported column names to logical names; pass
that table's map to `normalize_parquet_columns()` in the SRC model. MAIN's
disabled-source schema lookup applies the same configuration. DS-RARED uses
these settings to read `participant` as `subject` and rename `participant_id`
to `subject_id`.
