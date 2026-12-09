
    
    



select concept_curie
from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/concepts.csv')
where concept_curie is null


