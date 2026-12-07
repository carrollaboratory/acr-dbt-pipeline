
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select studymetadata_study_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_participant_lifespan_stage"
where studymetadata_study_id is null



  
  
      
    ) dbt_internal_test