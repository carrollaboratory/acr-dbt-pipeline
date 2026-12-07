
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."family_external_id__dbt_tmp"
  
    
    as (
      select
  family_family_id::text as "family_family_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_family_external_id"
    );
    
  