
    
    



select vocabulary_prefix
from read_csv('../../data/cmg_yale_uwash/enrichment/term_trawler/vocabulary.csv')
where vocabulary_prefix is null


