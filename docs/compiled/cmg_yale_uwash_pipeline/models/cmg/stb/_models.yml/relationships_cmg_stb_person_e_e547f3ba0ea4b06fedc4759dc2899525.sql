
    
    

with child as (
    select "Person_person_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_person_external_id"
    where "Person_person_id" is not null
),

parent as (
    select "person_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_person"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


