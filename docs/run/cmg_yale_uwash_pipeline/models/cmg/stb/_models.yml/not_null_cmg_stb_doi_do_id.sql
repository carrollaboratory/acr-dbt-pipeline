
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select do_id
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_doi"
where do_id is null



  
  
      
    ) dbt_internal_test