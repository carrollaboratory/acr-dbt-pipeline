
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."studymetadata_study_design__dbt_tmp"
  
    
    as (
      select
  studymetadata_study_id::text as "studymetadata_study_id",
  study_design_concept_curie::text as "study_design_concept_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_study_design"
    );
    
  