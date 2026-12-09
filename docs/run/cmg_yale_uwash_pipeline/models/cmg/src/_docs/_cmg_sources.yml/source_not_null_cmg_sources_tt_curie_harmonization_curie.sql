
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select curie
from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/curie_harmonization.csv')
where curie is null



  
  
      
    ) dbt_internal_test