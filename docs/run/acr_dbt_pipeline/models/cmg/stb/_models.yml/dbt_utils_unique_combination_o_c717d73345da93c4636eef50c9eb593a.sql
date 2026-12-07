
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        "File_file_id", "sample_id_sample_id"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_file_sample_id"
    group by "File_file_id", "sample_id_sample_id"
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test