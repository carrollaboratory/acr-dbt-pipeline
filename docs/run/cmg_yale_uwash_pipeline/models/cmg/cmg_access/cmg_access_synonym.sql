
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."synonym__dbt_tmp"
  
    
    as (
      select
  id::integer as "id",
  concept_curie::text as "concept_curie",
  display::text as "display",
  display_type::text as "display_type",
  language::text as "language"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_synonym"
    );
    
  