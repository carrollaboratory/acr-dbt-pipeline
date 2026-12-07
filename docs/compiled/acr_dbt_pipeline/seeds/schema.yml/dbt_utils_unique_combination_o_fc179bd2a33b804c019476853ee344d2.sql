





with validation_errors as (

    select
        study, consent_group
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."study_policy_defaults"
    group by study, consent_group
    having count(*) > 1

)

select *
from validation_errors


