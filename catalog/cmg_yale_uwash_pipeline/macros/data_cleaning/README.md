# Source concept extraction

[`extract_source_concepts`](extract_source_concepts.sql) builds a distinct
inventory of source text/code combinations for vocabulary review. It does not
map concepts or change the source tables. It uses DuckDB SQL.

## Configure and run

Edit the dictionary in
[`cmg_int_source_concepts.sql`](../../models/cmg/int/cmg_int_source_concepts.sql).
Each key is a `ref()` to a source/MAIN model; its value is a list of fields or
field pairs to extract. The initial configuration contains
`disease_description` + `disease_id`, `phenotype_description`, and code-only
`hpo_present` and `hpo_absent`.
It is a starting list, **not automatic discovery of all ontology columns**.
Disease text/code and HPO code fields currently split on literal `|`;
`phenotype_description` stays intact. Change these settings to match your data.

```jinja
{% set concept_sources = {
    ref('cmg_main_subject'): [
        {
            'text_column': 'disease_description',
            'concept_column': 'disease_id',
            'text_delimiter': '|',
            'concept_delimiter': '|',
            'dataset_column': 'source_snapshot'
        },
        {'concept_column': 'hpo_present', 'concept_delimiter': '|'},
        {'text_column': 'sex'}
    ],
    ref('cmg_main_sample'): [
        {'text_column': 'sample_source'}
    ]
} %}
{{ extract_source_concepts(concept_sources) }}
```

From the dbt project directory, build the model:

```bash
dbt run --select +cmg_int_source_concepts
```

The `+` also builds its upstream models; omit it if those are already current.
Inspect the resulting table directly, or compile the ready-made analysis:

```bash
dbt compile --select cmg_source_concepts
```

Run the compiled SQL from
`target/compiled/cmg_yale_uwash_pipeline/analysis/cmg/cmg_source_concepts.sql`
in your SQL client. The analysis reads the built INT table.

## Field options

| Option | Meaning |
| --- | --- |
| `text_column` | Source label column. Omit for code-only fields. |
| `concept_column` | Source code column. Omit for text-only fields needing mapping. |
| `dataset_column` | Optional source column whose distinct values are aggregated into `source_datasets` without adding rows. |
| `text_delimiter` | Literal separator for text. Omit to keep the cell as one token. |
| `concept_delimiter` | Literal separator for codes, independently configurable. |
| `concept_strip_chars` | Optional string of individual characters to remove from **each code token**, e.g. `"[]'"`. |

Supply at least one column per entry. Options must be non-empty strings.
Column names are quoted as identifiers, not treated as SQL expressions.
Delimiters are literal strings, not regular expressions. Nothing guesses
separators or splits on commas unless you explicitly configure `,`.
SQL NULLs are preserved; literal strings such as `"NA"` are not silently dropped.

## Output and pairing rules

| Column | Meaning |
| --- | --- |
| `table_ref` | Source table name, without database or schema. |
| `source_datasets` | Sorted distinct dataset names containing the raw cell pair; NULL when no dataset column is configured. |
| `raw_text` | Full original text cell, repeated for each extracted position; SQL NULL if absent. |
| `raw_concept` | Full original code cell, repeated for each position; SQL NULL if absent. |
| `normalized_text` | Text token with surrounding whitespace trimmed and internal whitespace collapsed; blank becomes NULL. |
| `normalized_concept` | Code token after optional character removal and the same whitespace cleanup; blank becomes NULL. |
| `text_column`, `concept_column` | Source column names (NULL for an omitted side). |
| `token_position` | Original 1-based position in the split lists. |

Split **before** cleaning, then pair by position up to the longer list's length.
Empty tokens retain their positions; missing partners are NULL. Never broadcast
one description across several codes, sort lists, deduplicate tokens, or form
a Cartesian product. Positions where both cleaned tokens are NULL are omitted.

For `raw_concept = 'HP:123|HP:456|'` and
`raw_text = 'cancer|anxiety|overweight'`:

| token_position | normalized_text | normalized_concept |
| --- | --- | --- |
| 1 | cancer | HP:123 |
| 2 | anxiety | HP:456 |
| 3 | overweight | NULL |

Each row retains both full raw cells. If codes were `HP:123||HP:456`, position 2
would still be an empty code, not shift `HP:456` onto the second label.
Unequal lengths are retained for review; positional pairing cannot prove that
the source labels actually describe those codes.

`clean_codes` is deliberately unchanged and not called: it sorts and deduplicates
codes, which would destroy pairing. This macro's `concept_strip_chars` supports
the character-removal part without reordering or splitting an already paired
token. Prefix repair, ontology validation, and vocabulary mapping are separate
steps; code spelling/case is preserved.

The grain is **one distinct raw cell pair per configured field and token
position**, not one row per subject. Dataset names are aggregated into
`source_datasets`, so the list does not multiply inventory rows. This is a
review inventory, not a row-level lineage table. It contains no subject
identifiers or occurrence counts.

## Safe downstream use

Do not join a source table to this inventory on `table_ref` alone, or join a
multi-value source cell directly to a single normalized token. Filter by table
**and column names**, and preserve positional pairing when transforming
source rows. Before using a vocabulary mapping, ensure one mapping per lookup
key: different raw values or text labels may normalize to the same code.
Joining the inventory directly on normalized code alone can multiply rows.

Synthetic regression fixtures are local-only under the repository's ignored
`collab/tests/` directory, outside the dbt project. They need no source files
and are not discovered by `dbt test`.

## Mapping source concepts

[`cmg_int_mappings`](../../models/cmg/int/cmg_int_mappings.sql) joins the
distinct source inventory back to `cmg_main_subject` to retain each source
snapshot, site, consent group, and input column. It applies the
`uwash_split_text_mapping_disease_and_phenotype` lookup only to UWash
`disease_description` and `phenotype_description`, then looks up MapDragon
records using the matching `source_system` for each input column. Source
values without a MapDragon match remain in the table with NULL mapping fields.
The current assertion mapping model includes code-only `hpo_present` values;
the broader source inventory also includes `hpo_absent`.

The model then joins `cmg_int_concept_metadata` using the unchanged mapped code,
or the normalized source code if there is no mapped code. The supplied
term-trawler crosswalk resolves aliases for lookup only. `concept_curie` is
populated only when a `tt_concepts` row exists; missing metadata does not remove
the source row or overwrite MapDragon codes or labels.

The UWash lookup does not provide token positions, so its `split_text` values
are emitted as separate text-only mapping rows. They retain the full original
text and UWash lookup provenance, but do not claim a positional link to any
tokenized concept code. The original source text/code token rows are retained
separately. The field-specific MapDragon source-system cases and UWash-only
condition are kept in [`map_cmg_source_concepts`](map_cmg_source_concepts.sql)
for direct review and extension when additional data sources need the split
mapping.

The synthetic mapping regression fixture follows the same local-only layout
under `collab/tests/`; it is not a dbt project test.

## Subject assertions

[`cmg_int_subject_assertions`](../../models/cmg/int/cmg_int_subject_assertions.sql)
expands the snapshot-level mappings back to subjects using the snapshot ID and
the original source fields. It creates disease (`de-`) and observation (`ob-`)
assertion IDs, retains unmapped source values, and puts matched Concept keys in the
`SubjectAssertion_concept` relation. UWash split-text rows remain separate
assertions and are not paired with source code tokens. The transformation is
defined directly in the model.

An assertion ID is based on subject, study, the original mapping/source key,
and (where supplied) the original intended value-concept code. Metadata
availability and canonical prefix spelling do not change these existing IDs.
If multiple source texts map to the same assertion,
one is selected deterministically as `concept_source`; the mapping inventory
retains the distinct source-text provenance.

The current `hpo_present` assertion path retains `loinc:LA9633-4` in
`value_concept_source` (and STB `value_source`), but creates a value-concept link
only if that code resolves to an exported Concept. Missing metadata leaves
`value_concept_curie` NULL. Original HPO codes remain in raw/provenance fields
and in `concept_source` for code-only inputs. Asserter and assertion-source types
remain NULL because the current source fields do not say who made an assertion
or how it was obtained. The data dictionary does not require these fields;
their accepted-value tests still validate them whenever values are supplied.
No CMG assertion-level external identifier is available, so the external-ID
scaffold remains empty.
