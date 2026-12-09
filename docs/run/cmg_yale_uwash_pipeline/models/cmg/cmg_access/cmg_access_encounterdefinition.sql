
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."encounterdefinition__dbt_tmp"
  
    
    as (
      select
  encounter_definition_id::text as "encounter_definition_id",
  name::text as "name",
  description::text as "description",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_encounterdefinition"
    );
    
  