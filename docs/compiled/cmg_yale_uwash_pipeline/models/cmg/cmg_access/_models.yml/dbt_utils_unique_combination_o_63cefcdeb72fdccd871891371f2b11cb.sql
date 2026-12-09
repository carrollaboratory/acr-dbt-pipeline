





with validation_errors as (

    select
        virtualbiorepository_vbr_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."virtualbiorepository_external_id"
    group by virtualbiorepository_vbr_id, external_id
    having count(*) > 1

)

select *
from validation_errors


