
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select activity_definition_id_activity_definition_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_encounterdefinition_activity_definition_id"
where activity_definition_id_activity_definition_id is null



  
  
      
    ) dbt_internal_test