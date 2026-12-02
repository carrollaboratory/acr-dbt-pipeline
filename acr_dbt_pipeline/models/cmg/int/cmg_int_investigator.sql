with investigator_source as (
select distinct
  trim(registered_identifier)::text as registered_identifier,
  nullif(trim(principal_investigator), '')::text as investigator_name,
  nullif(trim(investigator_institution), '')::text as institution,
  nullif(trim(investigator_title), '')::text as investigator_title,
  nullif(trim(investigator_email), '')::text as email
from {{ source('enrichment', 'cmg_src_study_principal_investigators') }}
),

study_investigator as (
select
  st.study_gid,
  st.access_policy_gid,
  src.investigator_name,
  src.institution,
  src.investigator_title,
  src.email
from investigator_source as src
left join {{ ref('cmg_int_study') }} as st
  on src.registered_identifier = st.registered_identifier
where src.investigator_name is not null
)

select
  {{ generate_md5_global_id(prefix='iv', descriptor=["study_gid", "investigator_name", "institution", "investigator_title", "email"]) }}::text as investigator_gid,
  {{ generate_descriptor_for_analysis(prefix='iv', descriptor=["study_gid", "investigator_name", "institution", "investigator_title", "email"]) }}::text as investigator_descriptor,
  *
from study_investigator
