
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  

select research_domain_concept_curie as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_research_domain"
where research_domain_concept_curie is not null
  and not 
    regexp_matches(cast(research_domain_concept_curie as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')



  
  
      
    ) dbt_internal_test