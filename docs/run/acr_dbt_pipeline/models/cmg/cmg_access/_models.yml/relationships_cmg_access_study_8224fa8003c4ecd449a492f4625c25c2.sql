
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select principal_investigator_id as from_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."study_principal_investigator"
    where principal_investigator_id is not null
),

parent as (
    select id as to_field
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."investigator"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test