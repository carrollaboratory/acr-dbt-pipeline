
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select investigator_gid
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_investigator"
where investigator_gid is null



  
  
      
    ) dbt_internal_test