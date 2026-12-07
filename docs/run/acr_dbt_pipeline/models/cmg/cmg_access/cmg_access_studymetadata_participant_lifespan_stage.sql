
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."studymetadata_participant_lifespan_stage__dbt_tmp"
  
    
    as (
      select
  studymetadata_study_id::text as "studymetadata_study_id",
  participant_lifespan_stage::text as "participant_lifespan_stage"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_participant_lifespan_stage"
    );
    
  