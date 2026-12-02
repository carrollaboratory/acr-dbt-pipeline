
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."hashdigest__dbt_tmp"
  
    
    as (
      select
  id::text as "id", -- CAMv0.2.2 dtype: integer
  hash_type::text as "hash_type",
  hash_value::text as "hash_value"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_hashdigest"
    );
    
  