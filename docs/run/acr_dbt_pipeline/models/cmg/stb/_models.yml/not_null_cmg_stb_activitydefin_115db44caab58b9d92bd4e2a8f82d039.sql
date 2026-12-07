
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select activitydefinition_activity_definition_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_activitydefinition_external_id"
where activitydefinition_activity_definition_id is null



  
  
      
    ) dbt_internal_test