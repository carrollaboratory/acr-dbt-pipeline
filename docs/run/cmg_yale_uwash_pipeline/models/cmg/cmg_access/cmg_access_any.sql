
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."any__dbt_tmp"
  
    
    as (
      select id::integer as "id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_any"
    );
    
  