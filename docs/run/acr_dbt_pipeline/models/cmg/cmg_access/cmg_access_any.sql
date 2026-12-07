
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."any__dbt_tmp"
  
    
    as (
      select id::integer as "id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_any"
    );
    
  