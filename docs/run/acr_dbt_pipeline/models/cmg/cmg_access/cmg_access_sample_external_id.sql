
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."sample_external_id__dbt_tmp"
  
    
    as (
      select
  sample_sample_id::text as "sample_sample_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_sample_external_id"
    );
    
  