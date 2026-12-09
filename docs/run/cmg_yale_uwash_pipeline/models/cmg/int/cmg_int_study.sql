
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_study__dbt_tmp"
  
    
    as (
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
from read_csv('../../data/cmg_yale_uwash/enrichment/AnVIL CMG Consent, DUO and MeSH Mapping - study 20261201.csv')
),

access_policy as (
select
  study,
  consent_group,
  access_policy_gid,
  access_policy_descriptor
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_access_policy"
)

select
  'st' || '-' || md5(coalesce(nullif(replace(regexp_replace(trim(cast(study as text)), '\s+', ' ', 'g'), '|', '/|'), ''), ''))::text as study_gid,
  'study:st-[' || coalesce(nullif(replace(regexp_replace(trim(cast(study as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || ']'::text as study_id_descriptor,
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
    );
    
  