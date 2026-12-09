
    
    

with child as (
    select "FamilyMembership_family_membership_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_familymembership_external_id"
    where "FamilyMembership_family_membership_id" is not null
),

parent as (
    select "family_membership_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_familymembership"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


