





with validation_errors as (

    select
        sample_sample_id, storage_method
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."sample_storage_method"
    group by sample_sample_id, storage_method
    having count(*) > 1

)

select *
from validation_errors


