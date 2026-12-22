# Main stage

Architecture-owned macros that stack `src` models with normalized column names
across the selected snapshots. The main stage combines rows but does not clean
values.

`unioned_srcs` defines the complete snapshot universe for this harmonization.
Site and consent filters determine which listed snapshots supply rows; the
others contribute schema-only columns as varchar NULLs, matching SRC's varchar
projection. `unioned_srcs` defaults to all configured Parquet snapshots when
empty or omitted. Schema lookup inspects raw Parquet columns, not columns
created solely by an inactive SRC model. Snapshot `table_names` and
`column_renames` mappings are applied, including DS-RARED's participant export.

The listed Parquet exports must be available when compiling or building MAIN.
Missing snapshot/table exports must be listed in `disabled_src_tables`; other
missing exports fail explicitly.

When no selected SRC model provides a domain, MAIN builds a zero-row varchar
table using the available schema-only Parquet schemas, including
`source_snapshot` and `source_snapshot_id`. At least one unioned table export
must supply the schema; otherwise compilation fails explicitly.
No inactive-source rows are included.
