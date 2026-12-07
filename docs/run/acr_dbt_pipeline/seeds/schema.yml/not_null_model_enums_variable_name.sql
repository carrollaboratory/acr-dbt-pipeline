
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select variable_name
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."model_enums"
where variable_name is null



  
  
      
    ) dbt_internal_test