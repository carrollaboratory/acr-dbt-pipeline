# Data profiling: analyses and macros

For a configurable ontology text/code inventory, see
[`cmg_source_concepts.sql`](cmg/cmg_source_concepts.sql) and the
[source concept extraction guide](../macros/data_cleaning/README.md).

Tools for answering questions like:

- Which datasets fill in which columns?
- Is this column unique? How many distinct values does it have?
- Does each `subject_id` belong to exactly one `family_id`?
- If I `left join` table A to table B, will I lose rows or duplicate them?

There are two kinds of tool:

| Tool | What it does | Where |
| --- | --- | --- |
| Profiling macros | Generate a `SELECT` query. Nothing is written to the database. | [`macros/ad_hoc/profiling.sql`](../macros/ad_hoc/profiling.sql) |
| `store_profile` | Profiles every column of a table and **saves** the result to a `profile_<table>` table, keeping history. | [`macros/ad_hoc/store_profile.sql`](../macros/ad_hoc/store_profile.sql) |

The macros are local copies originally sourced from dbt_pipeline_utils; call
them without a namespace (`profile_...`). Ready-made examples for the CMG tables are in [`cmg/profiling/`](cmg/profiling/).

> **Before you start:** the tables you profile must already be built (`dbt run`).
> The macros look up column names in the database, so they can't run against
> tables that don't exist yet.

---

## 1. How to run a profiling query

Run every `dbt` command from the `cmg_yale_uwash_pipeline/` directory.

### Option A: edit an example analysis file and compile it

1. Open a file in `analysis/cmg/profiling/` and change the table name or options.
2. Compile it:

   ```bash
   dbt compile -s cmg_profile_column_presence
   ```

3. The finished SQL is written to
   `target/compiled/cmg_yale_uwash_pipeline/analysis/cmg/profiling/cmg_profile_column_presence.sql`.
   Run it in R:

   ```r
   path <- "target/compiled/cmg_yale_uwash_pipeline/analysis/cmg/profiling/cmg_profile_column_presence.sql"
   result <- execute(paste(readLines(path), collapse = "\n"))
   print(result)
   ```

### Option B: a one-off query without a file

`dbt show` runs the query and prints the first rows:

```bash
dbt show --limit 100 --inline "{{ profile_distinct_counts(ref('cmg_main_sample'), group_by='source_snapshot') }}"
```

`dbt compile --inline` prints the SQL without running it (paste it into R):

```bash
dbt compile --inline "{{ profile_distinct_counts(ref('cmg_main_sample')) }}"
```

Tip: `dbt show` truncates wide tables. Add `--output json` to see every column.

### Table row counts by schema

After each successful build, the runner counts that run's dev and cam base
tables and saves the results in its dev schema as `schema_table_counts`:

```bash
scripts/cmg_run_consent_segments.sh --site yale --consent gru
```

Read or export the stored results with your preferred query tool:

```sql
select *
from cmg_yale_gru_dev.schema_table_counts
order by schema_name, table_name;
```

`--count-schema NAME` includes additional schemas in each run's counts.
To refresh counts directly without rebuilding, pass one schema name or a list
and specify the destination dev schema:

```bash
dbt run-operation count_schema_tables \
  --args '{"schemas": ["cmg_yale_gru_dev", "cmg_yale_gru_cam"], "output_schema": "cmg_yale_gru_dev"}'
```

The results contain `schema_name`, `table_name`, and `row_count`. Each run
replaces the previous results, excluding the destination table itself from
counts. Without `output_schema`, the macro uses `pipeline_schema`, falling
back to the target schema if that variable is absent. `output_table` defaults
to `schema_table_counts`. Schemas without base tables are reported without
failing; when none of the requested schemas has base tables, an empty results
table is saved. No CSV files are created.

---

---

## 2. Macro reference and how to read results

Arguments, output columns and how to interpret them are documented in
[`macros/ad_hoc/docs/profiling_quickstart.md`](../macros/ad_hoc/docs/profiling_quickstart.md).

### `store_profile` in this pipeline

```bash
dbt run-operation store_profile --args '{"profile_schema": "main_cmg", "profile_table": "cmg_main_subject", "profile_group_by": ["source_snapshot"]}'
```

Read the result in R:

```r
# Latest stored column profile for cmg_main_subject
execute("select * from main_cmg.profile_cmg_main_subject order by profiled_at desc, column_name")
```
