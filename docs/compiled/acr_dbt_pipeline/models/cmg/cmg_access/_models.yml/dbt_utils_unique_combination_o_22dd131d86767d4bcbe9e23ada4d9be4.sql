





with validation_errors as (

    select
        file_file_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."file_external_id"
    group by file_file_id, external_id
    having count(*) > 1

)

select *
from validation_errors


