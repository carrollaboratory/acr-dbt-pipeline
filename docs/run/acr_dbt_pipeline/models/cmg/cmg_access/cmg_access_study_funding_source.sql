
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."study_funding_source__dbt_tmp"
  
    
    as (
      select
  study_study_id::text as "study_study_id",
  funding_source::text as "funding_source"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_study_funding_source"
    );
    
  