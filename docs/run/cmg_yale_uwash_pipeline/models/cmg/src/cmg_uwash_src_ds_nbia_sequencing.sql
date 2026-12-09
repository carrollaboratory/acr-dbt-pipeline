
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_nbia_sequencing__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWASH_DS_NBIA_20250206_ANV5_202502201903/sequencing-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."sequencing_id" as varchar) as "sequencing_id",
  cast("raw"."alignment_method" as varchar) as "alignment_method",
  cast("raw"."analyte_type" as varchar) as "analyte_type",
  cast("raw"."data_processing_pipeline" as varchar) as "data_processing_pipeline",
  cast("raw"."date_data_generation" as varchar) as "date_data_generation",
  cast("raw"."exome_capture_platform" as varchar) as "exome_capture_platform",
  cast("raw"."library_prep_kit_method" as varchar) as "library_prep_kit_method",
  cast("raw"."reference_genome_build" as varchar) as "reference_genome_build",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."sequencing_assay" as varchar) as "sequencing_assay",
  cast("raw"."sequencing_id_fileref" as varchar) as "sequencing_id_fileref",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_ds_nbia' as varchar) as source_snapshot,
  cast('4a815323-5dc1-4a0c-93c0-1c2333345c4d' as varchar) as source_snapshot_id
from raw
    );
    
  