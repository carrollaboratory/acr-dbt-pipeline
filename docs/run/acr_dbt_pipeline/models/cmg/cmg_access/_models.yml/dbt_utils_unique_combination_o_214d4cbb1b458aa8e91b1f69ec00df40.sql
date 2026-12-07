
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        studymetadata_study_id, data_category_concept_curie
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."studymetadata_data_category"
    group by studymetadata_study_id, data_category_concept_curie
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test