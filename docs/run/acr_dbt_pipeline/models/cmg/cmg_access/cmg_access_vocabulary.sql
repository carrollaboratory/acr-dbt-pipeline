
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."vocabulary__dbt_tmp"
  
    
    as (
      select
  vocabulary_prefix::text as "vocabulary_prefix",
  name::text as "name",
  vocabulary_uri::text as "vocabulary_uri",
  vocabulary_id::text as "vocabulary_id",
  fhir_system::text as "fhir_system",
  description::text as "description",
  version::text as "version",
  vocabulary_source::text as "vocabulary_source"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_vocabulary"
    );
    
  