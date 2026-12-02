
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."accesspolicy_data_use_modifier__dbt_tmp"
  
    
    as (
      select
  accesspolicy_access_policy_id::text as "accesspolicy_access_policy_id",
  data_use_modifier::text as "data_use_modifier"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_accesspolicy_data_use_modifier"
    );
    
  