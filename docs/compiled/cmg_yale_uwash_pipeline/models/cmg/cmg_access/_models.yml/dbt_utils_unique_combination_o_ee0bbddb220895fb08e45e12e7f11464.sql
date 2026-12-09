





with validation_errors as (

    select
        study_study_id, funding_source
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."study_funding_source"
    group by study_study_id, funding_source
    having count(*) > 1

)

select *
from validation_errors


