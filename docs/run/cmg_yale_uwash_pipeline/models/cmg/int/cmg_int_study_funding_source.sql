
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_study_funding_source__dbt_tmp"
  
    
    as (
      select distinct
  st.study_gid,
  fs.study::text as study_source,
  fs.funding_source::text as funding_source
from read_csv('../../data/cmg_yale_uwash/enrichment/AnVIL CMG Consent, DUO and MeSH Mapping - funding_source 20261201.csv') as fs
left join "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_study" as st
  on trim(fs.study) = st.study
    );
    
  