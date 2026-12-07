
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select concept_curie
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."hardcoded_concepts"
where concept_curie is null



  
  
      
    ) dbt_internal_test