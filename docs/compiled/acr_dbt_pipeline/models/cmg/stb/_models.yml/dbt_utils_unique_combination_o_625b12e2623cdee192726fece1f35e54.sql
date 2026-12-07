





with validation_errors as (

    select
        "Study_study_id", "funding_source"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_study_funding_source"
    group by "Study_study_id", "funding_source"
    having count(*) > 1

)

select *
from validation_errors


