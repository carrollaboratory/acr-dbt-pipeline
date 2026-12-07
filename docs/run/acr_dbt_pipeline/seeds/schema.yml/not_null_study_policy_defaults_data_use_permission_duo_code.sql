
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select data_use_permission_duo_code
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."study_policy_defaults"
where data_use_permission_duo_code is null



  
  
      
    ) dbt_internal_test