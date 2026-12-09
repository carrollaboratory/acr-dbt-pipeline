
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select demographics_subject_id
from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."demographics_external_id"
where demographics_subject_id is null



  
  
      
    ) dbt_internal_test