
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."any__dbt_tmp"
  
    
    as (
      select id::integer as "id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_any"
    );
    
  