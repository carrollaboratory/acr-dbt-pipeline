
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select access_policy_gid
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_access_policy_modifier"
where access_policy_gid is null



  
  
      
    ) dbt_internal_test