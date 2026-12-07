
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select study_gid
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_study_funding_source"
where study_gid is null



  
  
      
    ) dbt_internal_test