
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."biospecimencollection__dbt_tmp"
  
    
    as (
      select
  biospecimen_collection_id::text as "biospecimen_collection_id",
  age_at_collection::text as "age_at_collection",
  method::text as "method",
  site::text as "site",
  spatial_qualifier::text as "spatial_qualifier",
  laterality::text as "laterality",
  encounter_id::text as "encounter_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_biospecimencollection"
    );
    
  