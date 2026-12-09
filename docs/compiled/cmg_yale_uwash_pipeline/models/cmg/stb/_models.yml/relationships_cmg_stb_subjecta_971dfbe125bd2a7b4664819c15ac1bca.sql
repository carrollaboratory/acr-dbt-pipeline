
    
    

with child as (
    select "SubjectAssertion_assertion_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_subjectassertion_value_concept"
    where "SubjectAssertion_assertion_id" is not null
),

parent as (
    select "assertion_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_subjectassertion"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


