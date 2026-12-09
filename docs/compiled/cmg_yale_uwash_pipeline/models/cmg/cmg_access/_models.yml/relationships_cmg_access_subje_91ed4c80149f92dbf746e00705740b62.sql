
    
    

with child as (
    select concept_concept_curie as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."subjectassertion_concept"
    where concept_concept_curie is not null
),

parent as (
    select concept_curie as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."concept"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


