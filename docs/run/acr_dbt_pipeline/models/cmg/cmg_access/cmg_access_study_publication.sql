
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."study_publication__dbt_tmp"
  
    
    as (
      select
  study_study_id::text as "study_study_id",
  publication_id::text as "publication_id" -- CAMv0.2.2 dtype: integer
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_study_publication"
    );
    
  