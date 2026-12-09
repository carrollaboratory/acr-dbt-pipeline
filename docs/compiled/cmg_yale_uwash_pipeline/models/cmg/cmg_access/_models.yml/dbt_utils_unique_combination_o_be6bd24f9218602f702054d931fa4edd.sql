





with validation_errors as (

    select
        demographics_subject_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."demographics_external_id"
    group by demographics_subject_id, external_id
    having count(*) > 1

)

select *
from validation_errors


