
    
    



select vocabulary_prefix
from read_csv('../../data/enrichment/term_trawler/vocabulary.csv')
where vocabulary_prefix is null


