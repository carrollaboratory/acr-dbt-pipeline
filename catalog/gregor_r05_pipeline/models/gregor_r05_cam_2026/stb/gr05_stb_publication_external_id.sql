{{ config(materialized='table') }}

select
  null::int as "publication_id",
  null::text as "external_id"
where 1 = 0
