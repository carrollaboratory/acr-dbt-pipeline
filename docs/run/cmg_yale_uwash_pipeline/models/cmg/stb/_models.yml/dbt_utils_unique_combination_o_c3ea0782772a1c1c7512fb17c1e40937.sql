
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        "FamilyRelationship_family_relationship_id", "external_id"
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_familyrelationship_external_id"
    group by "FamilyRelationship_family_relationship_id", "external_id"
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test