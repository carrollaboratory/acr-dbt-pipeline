{{ config(materialized='table') }}

select
  null::text as "study_study_id",
  id::text as "publication_id"
from {{ ref('cmg_src_study_publication') }}
