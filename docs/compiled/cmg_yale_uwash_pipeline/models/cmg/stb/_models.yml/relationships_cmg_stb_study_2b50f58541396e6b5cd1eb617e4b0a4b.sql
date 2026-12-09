
    
    

with child as (
    select "parent_study" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_study"
    where "parent_study" is not null
),

parent as (
    select "study_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_study"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


