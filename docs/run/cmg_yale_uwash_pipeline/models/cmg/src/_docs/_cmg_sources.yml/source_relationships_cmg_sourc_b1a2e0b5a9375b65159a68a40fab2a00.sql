
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select vocabulary_prefix as from_field
    from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/concepts.csv')
    where vocabulary_prefix is not null
),

parent as (
    select vocabulary_prefix as to_field
    from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/vocabulary.csv')
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test