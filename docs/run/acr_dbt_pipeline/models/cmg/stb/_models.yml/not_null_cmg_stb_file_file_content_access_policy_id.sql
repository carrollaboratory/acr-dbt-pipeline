
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select file_content_access_policy_id
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_file"
where file_content_access_policy_id is null



  
  
      
    ) dbt_internal_test