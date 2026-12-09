
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    curie as unique_field,
    count(*) as n_records

from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/curie_harmonization.csv')
where curie is not null
group by curie
having count(*) > 1



  
  
      
    ) dbt_internal_test