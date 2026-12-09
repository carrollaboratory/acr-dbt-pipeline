{#-
  Join key for matching source text to annotation text. Lowercases, turns every
  run of non-alphanumeric characters into one underscore, trims underscores and
  returns NULL when nothing is left. Apply it to both sides of a join.
  typo_fixes: {'materal': 'maternal'} replaces misspellings before cleaning.
  strip_trailing_number: drops a trailing counter ('sibling #1' -> 'sibling').
-#}
{%- macro normalize_mapping_key(expr, strip_trailing_number=false, typo_fixes={}) -%}
{%- set ns = namespace(sql="lower(trim(cast(" ~ expr ~ " as " ~ dbt.type_string() ~ ")))") -%}
{%- for typo, fix in typo_fixes.items() -%}
{%- set ns.sql = "replace(" ~ ns.sql ~ ", '" ~ typo ~ "', '" ~ fix ~ "')" -%}
{%- endfor -%}
{%- set ns.sql = "regexp_replace(" ~ ns.sql ~ ", '[^a-z0-9]+', '_', 'g')" -%}
{%- if strip_trailing_number -%}
{%- set ns.sql = "regexp_replace(" ~ ns.sql ~ ", '_?[0-9]+_?$', '', 'g')" -%}
{%- endif -%}
nullif(trim(both '_' from {{ ns.sql }}), '')
{%- endmacro -%}
