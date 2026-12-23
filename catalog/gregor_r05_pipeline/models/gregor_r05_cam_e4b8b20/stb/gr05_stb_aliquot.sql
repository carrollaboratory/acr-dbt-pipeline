{{ config(materialized='table') }}

select
  null::text as "aliquot_id",
  null::text as "sample_id",
  null::text as "availability_status",
  null::double as "quantity_number",
  null::text as "quantity_unit",
  null::double as "concentration_number",
  null::text as "concentration_unit",
  null::text as "access_policy_id",
  null::text as "study_id"
where 1 = 0
