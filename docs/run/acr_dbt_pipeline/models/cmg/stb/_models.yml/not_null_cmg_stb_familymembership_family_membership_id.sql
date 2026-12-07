
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select family_membership_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_familymembership"
where family_membership_id is null



  
  
      
    ) dbt_internal_test