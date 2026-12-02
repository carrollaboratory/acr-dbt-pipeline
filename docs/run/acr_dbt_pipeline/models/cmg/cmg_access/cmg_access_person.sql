
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."person__dbt_tmp"
  
    
    as (
      select
  person_id::text as "person_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_person"
    );
    
  