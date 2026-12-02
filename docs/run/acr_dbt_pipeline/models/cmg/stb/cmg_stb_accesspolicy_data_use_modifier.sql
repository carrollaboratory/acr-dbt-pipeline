
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."cmg_stb_accesspolicy_data_use_modifier__dbt_tmp"
  
    
    as (
      select distinct
    access_policy_gid::text as "accesspolicy_access_policy_id",
    coalesce(
    data_use_modifier_concept_curie, nullif(trim(cast(modifier_duo_code as TEXT)), ''))::text as "data_use_modifier"
from "acr_dbt_pipeline"."main_cmg"."cmg_int_access_policy_modifier"
    );
    
  