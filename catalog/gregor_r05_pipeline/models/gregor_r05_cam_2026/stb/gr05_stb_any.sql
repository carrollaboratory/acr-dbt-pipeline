{{ config(materialized='table') }}

select null::int as "id"
where 1 = 0
