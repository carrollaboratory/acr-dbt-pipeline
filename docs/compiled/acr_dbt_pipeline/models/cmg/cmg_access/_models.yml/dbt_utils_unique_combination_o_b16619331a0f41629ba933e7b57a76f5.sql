





with validation_errors as (

    select
        study_study_id, publication_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."study_publication"
    group by study_study_id, publication_id
    having count(*) > 1

)

select *
from validation_errors


