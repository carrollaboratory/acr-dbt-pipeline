
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select model_variable
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."hardcoded_concepts"
where model_variable is null



  
  
      
    ) dbt_internal_test