
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."file_external_id__dbt_tmp"
  
    
    as (
      select
  file_file_id::text as "file_file_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_file_external_id"
    );
    
  