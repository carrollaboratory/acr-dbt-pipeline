{{ config(materialized='table') }}

select
  null::text as "study_id",
  null::text as "selection_criteria",
  null::text as "vbr_id",
  null::int as "expected_number_of_participants",
  null::int as "actual_number_of_participants",
  null::text as "access_policy_id"
where 1 = 0
