
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select file_content_access_policy_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_file"
where file_content_access_policy_id is null



  
  
      
    ) dbt_internal_test