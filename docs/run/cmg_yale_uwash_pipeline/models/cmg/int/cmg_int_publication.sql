
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_publication__dbt_tmp"
  
    
    as (
      with study_publication as (
select distinct
  st.study_gid,
  st.access_policy_gid,
  trim(pub.bibliographic_reference)::text as bibliographic_reference,
  pub.website::text as website
from read_csv('../../data/cmg_yale_uwash/enrichment/AnVIL CMG Consent, DUO and MeSH Mapping - publication 20261201.csv') as pub
left join "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_study" as st
  on trim(pub.study) = st.study
where trim(pub.bibliographic_reference) is not null
  and trim(pub.bibliographic_reference) <> ''
)

select
  'pb' || '-' || md5(coalesce(nullif(replace(regexp_replace(trim(cast(study_gid as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(bibliographic_reference as text)), '\s+', ' ', 'g'), '|', '/|'), ''), ''))::text as publication_gid,
  'study_gid|bibliographic_reference:pb-[' || coalesce(nullif(replace(regexp_replace(trim(cast(study_gid as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(bibliographic_reference as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || ']'::text as publication_descriptor,
  *
from study_publication
    );
    
  