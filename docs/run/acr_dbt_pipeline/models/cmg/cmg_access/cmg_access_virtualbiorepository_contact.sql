
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."virtualbiorepository_contact__dbt_tmp"
  
    
    as (
      select
  virtualbiorepository_vbr_id::text as "virtualbiorepository_vbr_id",
  contact_id::text as "contact_id" -- CAMv0.2.2 dtype: integer
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_virtualbiorepository_contact"
    );
    
  