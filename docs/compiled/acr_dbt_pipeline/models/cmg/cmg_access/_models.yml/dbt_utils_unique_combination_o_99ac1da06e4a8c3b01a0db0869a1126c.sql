





with validation_errors as (

    select
        study_study_id, program
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."study_program"
    group by study_study_id, program
    having count(*) > 1

)

select *
from validation_errors


