
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay_subject_id__dbt_tmp"
  
    
    as (
      select
  assay_assay_id::text as "assay_assay_id",
  subject_id_subject_id::text as "subject_id_subject_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_assay_subject_id"
    );
    
  