





with validation_errors as (

    select
        dataset_dataset_id, publication_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."dataset_publication"
    group by dataset_dataset_id, publication_id
    having count(*) > 1

)

select *
from validation_errors


