
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select access_policy_id
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_biospecimencollection"
where access_policy_id is null



  
  
      
    ) dbt_internal_test