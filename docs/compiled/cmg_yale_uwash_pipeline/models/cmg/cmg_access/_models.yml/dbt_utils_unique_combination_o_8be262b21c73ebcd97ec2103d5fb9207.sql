





with validation_errors as (

    select
        doi_do_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."doi_external_id"
    group by doi_do_id, external_id
    having count(*) > 1

)

select *
from validation_errors


