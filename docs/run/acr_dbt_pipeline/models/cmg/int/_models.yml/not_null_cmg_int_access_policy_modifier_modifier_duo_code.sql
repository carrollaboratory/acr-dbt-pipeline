
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select modifier_duo_code
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_access_policy_modifier"
where modifier_duo_code is null



  
  
      
    ) dbt_internal_test