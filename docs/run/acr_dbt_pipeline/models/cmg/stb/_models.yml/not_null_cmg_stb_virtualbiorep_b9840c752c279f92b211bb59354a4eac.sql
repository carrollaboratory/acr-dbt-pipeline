
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select virtualbiorepository_vbr_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_virtualbiorepository_external_id"
where virtualbiorepository_vbr_id is null



  
  
      
    ) dbt_internal_test