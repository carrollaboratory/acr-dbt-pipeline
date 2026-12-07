
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select registered_identifier
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_study"
where registered_identifier is null



  
  
      
    ) dbt_internal_test