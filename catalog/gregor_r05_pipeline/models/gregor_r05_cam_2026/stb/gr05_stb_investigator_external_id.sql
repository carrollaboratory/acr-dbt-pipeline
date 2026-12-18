{{ config(materialized='table') }}

select
  null::int as "investigator_id",
  null::text as "external_id"
where 1 = 0
