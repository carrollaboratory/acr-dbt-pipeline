





with validation_errors as (

    select
        file_file_id, sample_id_sample_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."file_sample_id"
    group by file_file_id, sample_id_sample_id
    having count(*) > 1

)

select *
from validation_errors


