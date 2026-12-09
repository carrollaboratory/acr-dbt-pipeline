
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select concept_curie
from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/concepts.csv')
where concept_curie is null



  
  
      
    ) dbt_internal_test