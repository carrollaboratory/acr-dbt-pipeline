





with validation_errors as (

    select
        virtualbiorepository_vbr_id, contact_id
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."virtualbiorepository_contact"
    group by virtualbiorepository_vbr_id, contact_id
    having count(*) > 1

)

select *
from validation_errors


