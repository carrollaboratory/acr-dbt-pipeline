





with validation_errors as (

    select
        encounterdefinition_encounter_definition_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."encounterdefinition_external_id"
    group by encounterdefinition_encounter_definition_id, external_id
    having count(*) > 1

)

select *
from validation_errors


