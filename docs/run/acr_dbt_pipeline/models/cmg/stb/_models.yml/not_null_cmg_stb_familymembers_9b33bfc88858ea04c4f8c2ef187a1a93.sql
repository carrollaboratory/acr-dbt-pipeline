
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select familymembership_family_membership_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_familymembership_external_id"
where familymembership_family_membership_id is null



  
  
      
    ) dbt_internal_test