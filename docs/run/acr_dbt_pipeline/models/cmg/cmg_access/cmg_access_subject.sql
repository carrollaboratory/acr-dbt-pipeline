
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."subject__dbt_tmp"
  
    
    as (
      select
  subject_id::text as "subject_id",
  subject_type::text as "subject_type",
  organism_type::text as "organism_type",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_subject"
    );
    
  