





with validation_errors as (

    select
        familymembership_family_membership_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."familymembership_external_id"
    group by familymembership_family_membership_id, external_id
    having count(*) > 1

)

select *
from validation_errors


