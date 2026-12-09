
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_ep_sequencing__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWash_DS_EP_20250219_ANV5_202502201854/sequencing-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."sequencing_id" as varchar) as "sequencing_id",
  cast("raw"."alignment_method" as varchar) as "alignment_method",
  cast("raw"."analyte_type" as varchar) as "analyte_type",
  cast("raw"."data_processing_pipeline" as varchar) as "data_processing_pipeline",
  cast("raw"."date_data_generation" as varchar) as "date_data_generation",
  cast("raw"."exome_capture_platform" as varchar) as "exome_capture_platform",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast("raw"."library_prep_kit_method" as varchar) as "library_prep_kit_method",
  cast("raw"."reference_genome_build" as varchar) as "reference_genome_build",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."sequencing_assay" as varchar) as "sequencing_assay",
  cast("raw"."sequencing_id_fileref" as varchar) as "sequencing_id_fileref",
  cast("raw"."capture_region_bed_file" as varchar) as "capture_region_bed_file",
  cast('cmg_uwash_ds_ep' as varchar) as source_snapshot,
  cast('f71051be-17e3-42bf-b534-5af0e3740937' as varchar) as source_snapshot_id
from raw
    );
    
  