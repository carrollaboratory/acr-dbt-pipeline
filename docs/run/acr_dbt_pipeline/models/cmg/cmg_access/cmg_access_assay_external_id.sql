
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay_external_id__dbt_tmp"
  
    
    as (
      select
  assay_assay_id::text as "assay_assay_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_assay_external_id"
    );
    
  