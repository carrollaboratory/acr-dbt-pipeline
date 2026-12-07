
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select principal_investigator_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."study_principal_investigator"
where principal_investigator_id is null



  
  
      
    ) dbt_internal_test