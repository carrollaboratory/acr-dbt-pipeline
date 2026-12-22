{{ config(materialized='table') }}

select
  assertion_gid::text as "subjectassertion_assertion_id",
  phenotype_id::text as "external_id"
from {{ ref('gr05_int_subject_assertions') }}
