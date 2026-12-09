
    
    

select
    vocabulary_prefix as unique_field,
    count(*) as n_records

from read_csv('../../data/enrichment/term_trawler/vocabulary.csv')
where vocabulary_prefix is not null
group by vocabulary_prefix
having count(*) > 1


