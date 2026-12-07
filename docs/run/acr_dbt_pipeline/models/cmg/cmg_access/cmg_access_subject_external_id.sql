
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subject_external_id__dbt_tmp"
  
    
    as (
      select
  subject_subject_id::text as "subject_subject_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subject_external_id"
    );
    
  