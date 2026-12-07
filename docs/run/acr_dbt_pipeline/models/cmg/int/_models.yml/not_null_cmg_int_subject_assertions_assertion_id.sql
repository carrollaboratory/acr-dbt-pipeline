
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select assertion_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject_assertions"
where assertion_id is null



  
  
      
    ) dbt_internal_test