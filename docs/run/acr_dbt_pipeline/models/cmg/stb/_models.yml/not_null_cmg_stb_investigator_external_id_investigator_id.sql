
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select investigator_id
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_investigator_external_id"
where investigator_id is null



  
  
      
    ) dbt_internal_test