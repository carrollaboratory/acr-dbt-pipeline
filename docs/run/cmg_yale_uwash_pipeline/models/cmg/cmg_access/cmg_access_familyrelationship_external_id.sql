
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."familyrelationship_external_id__dbt_tmp"
  
    
    as (
      select
  familyrelationship_family_relationship_id::text as "familyrelationship_family_relationship_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_familyrelationship_external_id"
    );
    
  