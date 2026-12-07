
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."person_external_id__dbt_tmp"
  
    
    as (
      select
  person_person_id::text as "person_person_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_person_external_id"
    );
    
  