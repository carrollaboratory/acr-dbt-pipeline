
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay_file_id__dbt_tmp"
  
    
    as (
      select
  assay_assay_id::text as "assay_assay_id",
  file_id_file_id::text as "file_id_file_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_assay_file_id"
    );
    
  