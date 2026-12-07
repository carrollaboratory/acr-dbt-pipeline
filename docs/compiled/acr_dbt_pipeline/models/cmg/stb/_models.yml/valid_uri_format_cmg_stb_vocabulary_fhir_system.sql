

select fhir_system as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_vocabulary"
where fhir_system is not null
  and not 
    regexp_matches(cast(fhir_system as TEXT), '^([a-z][a-z0-9+.-]*://[^\s/][^\s]*|urn:[^\s]+)$')


