
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select expected_number_of_participants
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_studymetadata"
where expected_number_of_participants is null



  
  
      
    ) dbt_internal_test