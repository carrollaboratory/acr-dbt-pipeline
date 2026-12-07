
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        "StudyMetadata_study_id", "clinical_data_source_type"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_clinical_data_source_type"
    group by "StudyMetadata_study_id", "clinical_data_source_type"
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test