





with validation_errors as (

    select
        family_family_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."family_external_id"
    group by family_family_id, external_id
    having count(*) > 1

)

select *
from validation_errors


