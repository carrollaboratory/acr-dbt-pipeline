
    
    

with child as (
    select "Publication_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_publication_external_id"
    where "Publication_id" is not null
),

parent as (
    select "id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_publication"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


