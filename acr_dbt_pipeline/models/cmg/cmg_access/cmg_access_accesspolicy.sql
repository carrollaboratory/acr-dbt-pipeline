select
  access_policy_id::text as "access_policy_id",
  data_use_accession::text as "data_use_accession",
  {{ concept_if_valid('data_use_permission') }}::text as "data_use_permission",
  disease_limitation_source_code::text as "disease_limitation_source_code",
  disease_limitation_source_text::text as "disease_limitation_source_text",
  {{ concept_if_valid('disease_limitation_concept') }}::text as "disease_limitation_concept",
  access_description::text as "access_description",
  website::text as "website"
from {{ ref('cmg_stb_accesspolicy') }}
