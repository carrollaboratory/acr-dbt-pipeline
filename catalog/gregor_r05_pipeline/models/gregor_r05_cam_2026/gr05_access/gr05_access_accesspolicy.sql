select
  access_policy_id::text as "access_policy_id",
  data_use_accession::text as "data_use_accession",
  data_use_permission::text as "data_use_permission",
  disease_limitation_source_code::text as "disease_limitation_source_code",
  disease_limitation_source_text::text as "disease_limitation_source_text",
  disease_limitation_concept::text as "disease_limitation_concept",
  access_description::text as "access_description",
  website::text as "website"
from {{ ref('gr05_stb_accesspolicy') }}
