
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select file_id_file_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_dataset_file_id"
where file_id_file_id is null



  
  
      
    ) dbt_internal_test