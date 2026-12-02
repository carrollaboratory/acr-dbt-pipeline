
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."file_hash__dbt_tmp"
  
    
    as (
      select
  file_file_id::text as "file_file_id",
  hash_id::text as "hash_id" -- CAMv0.2.2 dtype: integer
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_file_hash"
    );
    
  