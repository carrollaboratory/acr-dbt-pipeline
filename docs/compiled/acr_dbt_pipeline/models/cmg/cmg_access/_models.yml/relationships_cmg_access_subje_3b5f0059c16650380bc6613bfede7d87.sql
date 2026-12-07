
    
    

with child as (
    select subjectassertion_assertion_id as from_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subjectassertion_value_concept"
    where subjectassertion_assertion_id is not null
),

parent as (
    select assertion_id as to_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subjectassertion"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


