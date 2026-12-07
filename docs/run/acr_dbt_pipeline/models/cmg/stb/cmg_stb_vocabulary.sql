
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_vocabulary__dbt_tmp"
  
    
    as (
      

select
    vocabulary_prefix,
    name,
    vocabulary_uri,
    vocabulary_id,
    fhir_system,
    description,
    version,
    vocabulary_source
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_vocabulary"
    );
    
  