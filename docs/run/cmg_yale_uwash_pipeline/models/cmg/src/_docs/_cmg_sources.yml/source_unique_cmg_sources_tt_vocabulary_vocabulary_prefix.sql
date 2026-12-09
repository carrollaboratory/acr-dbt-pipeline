
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    vocabulary_prefix as unique_field,
    count(*) as n_records

from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/vocabulary.csv')
where vocabulary_prefix is not null
group by vocabulary_prefix
having count(*) > 1



  
  
      
    ) dbt_internal_test