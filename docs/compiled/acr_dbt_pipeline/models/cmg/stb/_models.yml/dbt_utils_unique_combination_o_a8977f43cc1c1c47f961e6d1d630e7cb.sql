





with validation_errors as (

    select
        "VirtualBiorepository_vbr_id", "external_id"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_virtualbiorepository_external_id"
    group by "VirtualBiorepository_vbr_id", "external_id"
    having count(*) > 1

)

select *
from validation_errors


