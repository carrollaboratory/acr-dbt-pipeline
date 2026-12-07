





with validation_errors as (

    select
        dataset_dataset_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."dataset_external_id"
    group by dataset_dataset_id, external_id
    having count(*) > 1

)

select *
from validation_errors


