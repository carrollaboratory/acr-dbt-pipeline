
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_assay_sample_id__dbt_tmp"
  
    
    as (
      select distinct
  assay_gid::text as "assay_assay_id",
  sample_gid::text as "sample_id_sample_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_sequencing"
where sequencing_id is not null
and sample_id is not null
    );
    
  