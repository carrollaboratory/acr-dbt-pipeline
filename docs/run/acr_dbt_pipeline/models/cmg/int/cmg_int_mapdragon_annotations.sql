
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_mapdragon_annotations__dbt_tmp"
  
    
    as (
      select
  mappings.*,
  metadata.* exclude (source_concept)
from read_csv('../../data/src_supplements/mapdragon_annotations_talon.csv') as mappings
left join "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_concept_metadata" as metadata
    on metadata.source_concept = mappings.mapped_code
    );
    
  