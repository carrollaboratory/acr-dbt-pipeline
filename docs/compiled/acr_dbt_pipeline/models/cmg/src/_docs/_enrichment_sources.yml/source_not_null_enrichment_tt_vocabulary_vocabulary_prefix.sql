
    
    



select vocabulary_prefix
from read_csv('../../data/src_supplements/term_trawler/vocabulary.csv')
where vocabulary_prefix is null


