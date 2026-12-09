with study_source as (
select
  trim(registered_identifier)::text as study,
  trim(registered_identifier)::text as registered_identifier,
  trim(consent_group)::text as consent_group,
  parent_study::text as parent_study,
  study_title::text as study_title,
  study_code::text as study_code,
  study_short_name::text as study_short_name,
  program::text as program,
  study_description::text as study_description,
  website::text as website,
  acknowledgements::text as acknowledgments,
  citation_statement::text as citation_statement
from {{ source('cmg_enrichment', 'cmg_src_study') }}
),

access_policy as (
select
  study,
  consent_group,
  access_policy_gid,
  access_policy_descriptor
from {{ ref('cmg_int_access_policy') }}
)

select
  {{ generate_md5_global_id(prefix='st', descriptor=["study"]) }}::text as study_gid,
  {{ generate_descriptor_for_analysis(prefix='st', descriptor=["study"]) }}::text as study_id_descriptor,
  study,
  registered_identifier,
  consent_group,
  access_policy.access_policy_gid,
  access_policy.access_policy_descriptor,
  parent_study,
  study_title,
  study_code,
  study_short_name,
  program,
  study_description,
  website,
  acknowledgments,
  citation_statement
from study_source
left join access_policy
using (study, consent_group)
