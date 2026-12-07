
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select familyrelationship_family_relationship_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_familyrelationship_external_id"
where familyrelationship_family_relationship_id is null



  
  
      
    ) dbt_internal_test