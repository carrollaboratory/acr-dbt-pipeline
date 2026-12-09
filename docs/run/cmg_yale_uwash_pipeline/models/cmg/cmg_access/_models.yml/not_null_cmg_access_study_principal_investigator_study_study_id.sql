
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select study_study_id
from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."study_principal_investigator"
where study_study_id is null



  
  
      
    ) dbt_internal_test