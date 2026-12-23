{{ config(materialized='table') }}

select
  null::int as "id",
  null::text as "concept_curie",
  null::text as "deprecation_type",
  null::text as "replacement_curie"
where 1 = 0
