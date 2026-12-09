





with validation_errors as (

    select
        subjectassertion_assertion_id, value_concept_concept_curie
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."subjectassertion_value_concept"
    group by subjectassertion_assertion_id, value_concept_concept_curie
    having count(*) > 1

)

select *
from validation_errors


