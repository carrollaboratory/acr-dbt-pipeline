
    
    

with child as (
    select "Assay_assay_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_assay_external_id"
    where "Assay_assay_id" is not null
),

parent as (
    select "assay_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_assay"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


