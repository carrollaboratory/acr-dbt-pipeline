
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select hash_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."file_hash"
where hash_id is null



  
  
      
    ) dbt_internal_test