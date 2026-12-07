
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept__dbt_tmp"
  
    
    as (
      select
  concept_curie::text as "concept_curie",
  concept_id::integer as "concept_id",
  vocabulary_prefix::text as "vocabulary_prefix",
  concept_code::text as "concept_code",
  display::text as "display",
  definition::text as "definition"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_concept"
    );
    
  