
    
    

with child as (
    select "Subject_subject_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_subject_external_id"
    where "Subject_subject_id" is not null
),

parent as (
    select "subject_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_subject"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


