
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        "EncounterDefinition_encounter_definition_id", "activity_definition_id_activity_definition_id"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_encounterdefinition_activity_definition_id"
    group by "EncounterDefinition_encounter_definition_id", "activity_definition_id_activity_definition_id"
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test