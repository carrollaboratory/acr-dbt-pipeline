select distinct
  family_id,
  {{ generate_md5_global_id(prefix='fy', descriptor=["family_id"]) }}::text  as family_gid,
  {{ generate_descriptor_for_analysis(prefix='fy', descriptor=["family_id"]) }}::text as family_id_descriptor,
  cast(null as text) as "family_type",
  cast(null as text) as "family_description",
  null::text as "consanguinity", -- TODO : could get this from the family raw table
  null::text as "family_study_focus",
  access_policy_gid::text as "access_policy_id",
  study_gid::text as "study_id",
  study::text as "study",
  access_policy_gid,
  study_gid
from {{ ref('gr05_int_subject') }}
where family_id is not null