
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."dataset_publication__dbt_tmp"
  
    
    as (
      select
  dataset_dataset_id::text as "dataset_dataset_id",
  publication_id::text as "publication_id" -- CAMv0.2.2 dtype: integer
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_dataset_publication"
    );
    
  