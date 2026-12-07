
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select program
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."study_program"
where program is null



  
  
      
    ) dbt_internal_test