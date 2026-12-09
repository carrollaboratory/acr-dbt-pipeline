
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select "VirtualBiorepository_vbr_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_virtualbiorepository_external_id"
    where "VirtualBiorepository_vbr_id" is not null
),

parent as (
    select "vbr_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_virtualbiorepository"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test