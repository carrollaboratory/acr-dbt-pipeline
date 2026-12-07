





with validation_errors as (

    select
        "Study_study_id", "publication_id"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_study_publication"
    group by "Study_study_id", "publication_id"
    having count(*) > 1

)

select *
from validation_errors


