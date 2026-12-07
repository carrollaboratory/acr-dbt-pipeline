
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select research_domain_concept_curie
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_research_domain"
where research_domain_concept_curie is null



  
  
      
    ) dbt_internal_test