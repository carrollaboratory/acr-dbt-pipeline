





with validation_errors as (

    select
        demographics_subject_id, race_concept_curie
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."demographics_race"
    group by demographics_subject_id, race_concept_curie
    having count(*) > 1

)

select *
from validation_errors


