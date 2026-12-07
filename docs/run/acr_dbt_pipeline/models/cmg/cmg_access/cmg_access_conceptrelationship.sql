
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."conceptrelationship__dbt_tmp"
  
    
    as (
      select
  id::integer as "id",
  concept_curie::text as "concept_curie",
  target_concept_curie::text as "target_concept_curie",
  relationship_curie::text as "relationship_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_conceptrelationship"
    );
    
  