
    
    

select
    concept_curie as unique_field,
    count(*) as n_records

from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/concepts.csv')
where concept_curie is not null
group by concept_curie
having count(*) > 1


