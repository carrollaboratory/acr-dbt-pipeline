
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select consent_group
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."study_policy_defaults"
where consent_group is null



  
  
      
    ) dbt_internal_test