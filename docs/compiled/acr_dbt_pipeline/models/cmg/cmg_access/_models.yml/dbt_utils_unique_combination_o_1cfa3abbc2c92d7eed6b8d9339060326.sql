





with validation_errors as (

    select
        sample_sample_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."sample_external_id"
    group by sample_sample_id, external_id
    having count(*) > 1

)

select *
from validation_errors


