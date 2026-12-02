
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."cmg_int_investigator__dbt_tmp"
  
    
    as (
      with investigator_source as (
select distinct
  trim(study)::text as study,
  nullif(trim(principal_investigator), '')::text as investigator_name,
  nullif(trim(investigator_institution), '')::text as institution,
  nullif(trim(investigator_title), '')::text as investigator_title,
  nullif(trim(investigator_email), '')::text as email
from read_csv('../../data/src_supplements/AnVIL CMG Consent, DUO and MeSH Mapping - principal_investigator 20261201.csv')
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
left join "acr_dbt_pipeline"."main_cmg"."cmg_int_study" as st
  on src.study = st.study
where src.investigator_name is not null
)

select
  'iv' || '-' || md5(coalesce(nullif(replace(regexp_replace(trim(cast(study_gid as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(investigator_name as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(institution as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(investigator_title as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(email as text)), '\s+', ' ', 'g'), '|', '/|'), ''), ''))::text as investigator_gid,
  'study_gid|investigator_name|institution|investigator_title|email:iv-[' || coalesce(nullif(replace(regexp_replace(trim(cast(study_gid as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(investigator_name as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(institution as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(investigator_title as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(email as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || ']'::text as investigator_descriptor,
  *
from study_investigator
    );
    
  