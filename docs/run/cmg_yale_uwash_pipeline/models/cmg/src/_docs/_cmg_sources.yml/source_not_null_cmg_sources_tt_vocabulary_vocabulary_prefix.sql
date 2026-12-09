
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select vocabulary_prefix
from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/vocabulary.csv')
where vocabulary_prefix is null



  
  
      
    ) dbt_internal_test