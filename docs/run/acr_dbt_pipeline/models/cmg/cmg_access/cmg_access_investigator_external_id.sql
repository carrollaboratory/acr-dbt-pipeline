
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."investigator_external_id__dbt_tmp"
  
    
    as (
      select
  investigator_id::text as "investigator_id", -- CAMv0.2.2 dtype: integer
  external_id::text as "external_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_investigator_external_id"
    );
    
  