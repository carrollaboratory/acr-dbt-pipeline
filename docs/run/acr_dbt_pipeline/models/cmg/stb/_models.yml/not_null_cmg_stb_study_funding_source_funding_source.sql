
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select funding_source
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_study_funding_source"
where funding_source is null



  
  
      
    ) dbt_internal_test