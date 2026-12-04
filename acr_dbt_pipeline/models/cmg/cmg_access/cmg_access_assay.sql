select
  assay_id::text as "assay_id",
  {{ concept_if_valid('assay_type') }}::text as "assay_type",
  assay_source::text as "assay_source",
  activity_definition_id::text as "activity_definition_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from {{ ref('cmg_stb_assay') }}
