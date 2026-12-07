
    
    

with child as (
    select "AccessPolicy_access_policy_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_accesspolicy_data_use_modifier"
    where "AccessPolicy_access_policy_id" is not null
),

parent as (
    select "access_policy_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_accesspolicy"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


