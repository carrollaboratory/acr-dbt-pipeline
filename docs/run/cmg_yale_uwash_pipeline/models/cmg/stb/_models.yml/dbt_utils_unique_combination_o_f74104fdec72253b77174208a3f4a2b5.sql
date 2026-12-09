
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        "Dataset_dataset_id", "publication_id"
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_dataset_publication"
    group by "Dataset_dataset_id", "publication_id"
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test