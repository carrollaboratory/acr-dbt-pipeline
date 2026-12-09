
    
    

with child as (
    select "principal_investigator_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_study_principal_investigator"
    where "principal_investigator_id" is not null
),

parent as (
    select "id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_investigator"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


