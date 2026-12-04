
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."assay_subject_id__dbt_tmp"
  
    
    as (
      select
  assay_assay_id::text as "assay_assay_id",
  subject_id_subject_id::text as "subject_id_subject_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_assay_subject_id"
    );
    
  