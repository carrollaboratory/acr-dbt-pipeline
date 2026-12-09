
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."encounter_external_id__dbt_tmp"
  
    
    as (
      select
  encounter_encounter_id::text as "encounter_encounter_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_encounter_external_id"
    );
    
  