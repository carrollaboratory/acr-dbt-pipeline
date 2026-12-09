
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_study_contact__dbt_tmp"
  
    
    as (
      select distinct
    study_gid::text as "study_study_id",
    investigator_gid::text as "contact_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_investigator"
where study_gid is not null
    );
    
  