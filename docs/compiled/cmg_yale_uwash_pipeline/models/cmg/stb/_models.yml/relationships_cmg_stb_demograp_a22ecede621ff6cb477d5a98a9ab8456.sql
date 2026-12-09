
    
    

with child as (
    select "Demographics_subject_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_demographics_external_id"
    where "Demographics_subject_id" is not null
),

parent as (
    select "subject_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_demographics"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


