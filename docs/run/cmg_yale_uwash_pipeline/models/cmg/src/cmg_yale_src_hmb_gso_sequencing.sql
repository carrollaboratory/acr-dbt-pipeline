
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_hmb_gso_sequencing__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_Yale_HMB_GSO_20221020_ANV5_202410011834/sequencing-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."sequencing_id" as varchar) as "sequencing_id",
  cast("raw"."alignment_method" as varchar) as "alignment_method",
  cast("raw"."analyte_type" as varchar) as "analyte_type",
  cast("raw"."data_processing_pipeline" as varchar) as "data_processing_pipeline",
  cast("raw"."date_data_generation" as varchar) as "date_data_generation",
  cast("raw"."functional_equivalence_standard" as varchar) as "functional_equivalence_standard",
  cast("raw"."library_prep_kit_method" as varchar) as "library_prep_kit_method",
  cast("raw"."reference_genome_build" as varchar) as "reference_genome_build",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."seq_filename" as varchar) as "seq_filename",
  cast("raw"."sequencing_assay" as varchar) as "sequencing_assay",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast("raw"."sequencing_id_fileref" as varchar) as "sequencing_id_fileref",
  cast('cmg_yale_hmb_gso' as varchar) as source_snapshot,
  cast('5ee23a8c-e9d7-49b9-b23e-ecf1c1cf51a1' as varchar) as source_snapshot_id
from raw
    );
    
  