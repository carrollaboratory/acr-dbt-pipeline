
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."accesspolicy_data_use_modifier__dbt_tmp"
  
    
    as (
      select
  accesspolicy_access_policy_id::text as "accesspolicy_access_policy_id",
  data_use_modifier::text as "data_use_modifier"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_accesspolicy_data_use_modifier"
where case when data_use_modifier in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then data_use_modifier end is not null
    );
    
  