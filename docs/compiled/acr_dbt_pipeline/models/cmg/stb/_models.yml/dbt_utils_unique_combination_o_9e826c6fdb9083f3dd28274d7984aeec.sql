





with validation_errors as (

    select
        "AccessPolicy_access_policy_id", "data_use_modifier"
    from "acr_dbt_pipeline"."main_cmg"."cmg_stb_accesspolicy_data_use_modifier"
    group by "AccessPolicy_access_policy_id", "data_use_modifier"
    having count(*) > 1

)

select *
from validation_errors


