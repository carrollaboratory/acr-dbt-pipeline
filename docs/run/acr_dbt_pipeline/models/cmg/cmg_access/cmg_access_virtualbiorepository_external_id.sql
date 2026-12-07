
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."virtualbiorepository_external_id__dbt_tmp"
  
    
    as (
      select
  virtualbiorepository_vbr_id::text as "virtualbiorepository_vbr_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_virtualbiorepository_external_id"
    );
    
  