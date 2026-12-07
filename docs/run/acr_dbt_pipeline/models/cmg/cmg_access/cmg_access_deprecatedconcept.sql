
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."deprecatedconcept__dbt_tmp"
  
    
    as (
      select
  id::integer as "id",
  concept_curie::text as "concept_curie",
  deprecation_type::text as "deprecation_type",
  replacement_curie::text as "replacement_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_deprecatedconcept"
    );
    
  