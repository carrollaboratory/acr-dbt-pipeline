





with validation_errors as (

    select
        dataset_dataset_id, file_id_file_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."dataset_file_id"
    group by dataset_dataset_id, file_id_file_id
    having count(*) > 1

)

select *
from validation_errors


