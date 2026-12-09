
    
    

with child as (
    select "FamilyRelationship_family_relationship_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_familyrelationship_external_id"
    where "FamilyRelationship_family_relationship_id" is not null
),

parent as (
    select "family_relationship_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_familyrelationship"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


