
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."doi__dbt_tmp"
  
    
    as (
      select
  do_id::text as "do_id",
  bibliographic_reference::text as "bibliographic_reference",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_doi"
    );
    
  