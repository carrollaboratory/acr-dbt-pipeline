
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."studymetadata_external_id__dbt_tmp"
  
    
    as (
      select
  studymetadata_study_id::text as "studymetadata_study_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_studymetadata_external_id"
    );
    
  