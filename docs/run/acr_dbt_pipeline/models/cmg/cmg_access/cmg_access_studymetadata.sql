
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."studymetadata__dbt_tmp"
  
    
    as (
      select
  study_id::text as "study_id",
  selection_criteria::text as "selection_criteria",
  vbr_id::text as "vbr_id",
  expected_number_of_participants::integer as "expected_number_of_participants",
  actual_number_of_participants::integer as "actual_number_of_participants",
  access_policy_id::text as "access_policy_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata"
    );
    
  