
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select subject_type
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subject"
where subject_type is null



  
  
      
    ) dbt_internal_test