
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select familyrelationship_family_relationship_id as from_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."familyrelationship_external_id"
    where familyrelationship_family_relationship_id is not null
),

parent as (
    select family_relationship_id as to_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."familyrelationship"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test