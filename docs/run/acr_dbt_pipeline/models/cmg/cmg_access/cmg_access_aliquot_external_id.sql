
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."aliquot_external_id__dbt_tmp"
  
    
    as (
      select
  aliquot_aliquot_id::text as "aliquot_aliquot_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_aliquot_external_id"
    );
    
  