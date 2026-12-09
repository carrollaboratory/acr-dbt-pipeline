
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."record_external_id__dbt_tmp"
  
    
    as (
      select
  record_id::integer as "record_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_record_external_id"
    );
    
  