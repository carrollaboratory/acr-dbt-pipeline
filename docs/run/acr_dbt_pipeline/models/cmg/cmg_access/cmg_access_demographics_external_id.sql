
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."demographics_external_id__dbt_tmp"
  
    
    as (
      select
  demographics_subject_id::text as "demographics_subject_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_demographics_external_id"
    );
    
  