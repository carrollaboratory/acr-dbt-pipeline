select
  sample_id::text as "sample_id",
  biospecimen_collection_id::text as "biospecimen_collection_id",
  parent_sample_id::text as "parent_sample_id",
  {{ concept_if_valid('sample_type') }}::text as "sample_type",
  subject_id::text as "subject_id",
  availability_status::text as "availability_status",
  quantity_number::text as "quantity_number",
  quantity_unit::text as "quantity_unit",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_sample') }}
where subject_id is not null
