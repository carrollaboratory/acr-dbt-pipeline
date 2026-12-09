
    
    

with child as (
    select "sample_id_sample_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_assay_sample_id"
    where "sample_id_sample_id" is not null
),

parent as (
    select "sample_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_sample"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


