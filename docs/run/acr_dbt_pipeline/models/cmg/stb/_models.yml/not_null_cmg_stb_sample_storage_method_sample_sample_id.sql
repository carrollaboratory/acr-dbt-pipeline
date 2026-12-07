
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select sample_sample_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_sample_storage_method"
where sample_sample_id is null



  
  
      
    ) dbt_internal_test