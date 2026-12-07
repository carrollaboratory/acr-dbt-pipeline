





with validation_errors as (

    select
        "Demographics_subject_id", "race_concept_curie"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_demographics_race"
    group by "Demographics_subject_id", "race_concept_curie"
    having count(*) > 1

)

select *
from validation_errors


