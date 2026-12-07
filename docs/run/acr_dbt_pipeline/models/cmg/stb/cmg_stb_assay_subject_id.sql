
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_assay_subject_id__dbt_tmp"
  
    
    as (
      select distinct
  assay_gid::text as "assay_assay_id",
  subject_gid::text as "subject_id_subject_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_sequencing" seq
where sequencing_id is not null
and subject_id is not null
    );
    
  