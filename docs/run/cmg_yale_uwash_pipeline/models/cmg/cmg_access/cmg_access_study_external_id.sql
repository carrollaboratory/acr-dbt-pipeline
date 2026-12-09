
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."study_external_id__dbt_tmp"
  
    
    as (
      select
  study_study_id::text as "study_study_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_study_external_id"
    );
    
  