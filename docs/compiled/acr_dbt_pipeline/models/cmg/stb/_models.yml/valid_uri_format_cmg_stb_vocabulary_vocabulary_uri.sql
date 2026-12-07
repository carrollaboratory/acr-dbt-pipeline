

select vocabulary_uri as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_vocabulary"
where vocabulary_uri is not null
  and not 
    regexp_matches(cast(vocabulary_uri as TEXT), '^([a-z][a-z0-9+.-]*://[^\s/][^\s]*|urn:[^\s]+)$')


