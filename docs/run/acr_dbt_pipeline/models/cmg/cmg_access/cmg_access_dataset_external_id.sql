
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."dataset_external_id__dbt_tmp"
  
    
    as (
      select
  dataset_dataset_id::text as "dataset_dataset_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_dataset_external_id"
    );
    
  