
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."person__dbt_tmp"
  
    
    as (
      select
  person_id::text as "person_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_person"
    );
    
  