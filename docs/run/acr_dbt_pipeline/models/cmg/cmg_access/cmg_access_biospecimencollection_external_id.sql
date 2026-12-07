
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."biospecimencollection_external_id__dbt_tmp"
  
    
    as (
      select
  biospecimencollection_biospecimen_collection_id::text as "biospecimencollection_biospecimen_collection_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_biospecimencollection_external_id"
    );
    
  