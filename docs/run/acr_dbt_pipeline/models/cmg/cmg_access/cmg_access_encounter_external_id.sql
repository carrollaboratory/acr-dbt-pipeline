
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."encounter_external_id__dbt_tmp"
  
    
    as (
      select
  encounter_encounter_id::text as "encounter_encounter_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_encounter_external_id"
    );
    
  