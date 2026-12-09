
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_mapdragon_annotations__dbt_tmp"
  
    
    as (
      select
  mappings.*,
  metadata.* exclude (source_concept)
from read_csv('../../data/cmg_yale_uwash/enrichment/mapdragon_annotations_talon.csv') as mappings
left join "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_concept_metadata" as metadata
    on metadata.source_concept = mappings.mapped_code
    );
    
  