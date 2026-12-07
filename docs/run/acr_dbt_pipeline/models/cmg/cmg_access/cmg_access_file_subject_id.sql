
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."file_subject_id__dbt_tmp"
  
    
    as (
      select
  file_file_id::text as "file_file_id",
  subject_id_subject_id::text as "subject_id_subject_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_file_subject_id"
    );
    
  