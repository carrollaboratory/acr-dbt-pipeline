
    
    

with child as (
    select virtualbiorepository_vbr_id as from_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."virtualbiorepository_external_id"
    where virtualbiorepository_vbr_id is not null
),

parent as (
    select vbr_id as to_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."virtualbiorepository"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


