
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        "Sample_sample_id", "storage_method"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_sample_storage_method"
    group by "Sample_sample_id", "storage_method"
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test