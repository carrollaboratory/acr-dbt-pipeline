
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."encounter__dbt_tmp"
  
    
    as (
      select
  encounter_id::text as "encounter_id",
  subject_id::text as "subject_id",
  encounter_definition_id::text as "encounter_definition_id",
  age_at_event::integer as "age_at_event",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_encounter"
    );
    
  