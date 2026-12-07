
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select contact_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."virtualbiorepository_contact"
where contact_id is null



  
  
      
    ) dbt_internal_test