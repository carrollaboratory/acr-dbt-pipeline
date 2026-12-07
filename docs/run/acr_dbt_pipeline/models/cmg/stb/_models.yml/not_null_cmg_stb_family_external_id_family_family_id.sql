
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select family_family_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_family_external_id"
where family_family_id is null



  
  
      
    ) dbt_internal_test