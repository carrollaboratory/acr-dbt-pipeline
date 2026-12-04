
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."publication__dbt_tmp"
  
    
    as (
      select
  id::text as "id", -- CAMv0.2.2 dtype: integer
  bibliographic_reference::text as "bibliographic_reference",
  website::text as "website",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_publication"
    );
    
  