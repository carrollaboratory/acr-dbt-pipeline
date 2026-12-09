





with validation_errors as (

    select
        study_study_id, contact_id
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."study_contact"
    group by study_study_id, contact_id
    having count(*) > 1

)

select *
from validation_errors


