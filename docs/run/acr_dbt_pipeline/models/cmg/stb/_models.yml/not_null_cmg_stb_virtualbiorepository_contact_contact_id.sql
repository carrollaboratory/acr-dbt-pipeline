
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select contact_id
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_virtualbiorepository_contact"
where contact_id is null



  
  
      
    ) dbt_internal_test