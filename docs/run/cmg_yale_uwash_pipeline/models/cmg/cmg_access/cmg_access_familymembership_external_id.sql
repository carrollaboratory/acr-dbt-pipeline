
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."familymembership_external_id__dbt_tmp"
  
    
    as (
      select
  familymembership_family_membership_id::text as "familymembership_family_membership_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_familymembership_external_id"
    );
    
  