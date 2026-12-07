
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        sample_sample_id, processing
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."sample_processing"
    group by sample_sample_id, processing
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test