
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."studymetadata_clinical_data_source_type__dbt_tmp"
  
    
    as (
      select
  studymetadata_study_id::text as "studymetadata_study_id",
  clinical_data_source_type::text as "clinical_data_source_type"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_studymetadata_clinical_data_source_type"
    );
    
  