
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."doi_external_id__dbt_tmp"
  
    
    as (
      select
  doi_do_id::text as "doi_do_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_doi_external_id"
    );
    
  