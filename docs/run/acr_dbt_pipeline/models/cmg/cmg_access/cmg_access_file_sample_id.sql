
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."file_sample_id__dbt_tmp"
  
    
    as (
      select
  file_file_id::text as "file_file_id",
  sample_id_sample_id::text as "sample_id_sample_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_file_sample_id"
    );
    
  