
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_study_publication__dbt_tmp"
  
    
    as (
      select distinct
    study_gid::text as "study_study_id",
    publication_gid::text as "publication_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_publication"
where study_gid is not null
    );
    
  