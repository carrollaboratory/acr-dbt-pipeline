





with validation_errors as (

    select
        aliquot_aliquot_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."aliquot_external_id"
    group by aliquot_aliquot_id, external_id
    having count(*) > 1

)

select *
from validation_errors


