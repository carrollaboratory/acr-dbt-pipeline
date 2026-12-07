
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select enumeration_code
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."model_enums"
where enumeration_code is null



  
  
      
    ) dbt_internal_test