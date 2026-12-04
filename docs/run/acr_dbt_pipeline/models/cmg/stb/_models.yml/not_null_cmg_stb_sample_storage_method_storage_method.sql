
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select storage_method
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_sample_storage_method"
where storage_method is null



  
  
      
    ) dbt_internal_test