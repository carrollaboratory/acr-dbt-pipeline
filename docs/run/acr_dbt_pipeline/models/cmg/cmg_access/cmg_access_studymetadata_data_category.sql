
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."studymetadata_data_category__dbt_tmp"
  
    
    as (
      select
  studymetadata_study_id::text as "studymetadata_study_id",
  data_category_concept_curie::text as "data_category_concept_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_data_category"
    );
    
  