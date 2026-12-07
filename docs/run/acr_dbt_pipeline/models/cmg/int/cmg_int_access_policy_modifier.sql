
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_access_policy_modifier__dbt_tmp"
  
    
    as (
      with policy_modifier as (
select distinct
  access_policy_gid,
  trim(modifier.code)::text as modifier_duo_code
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_anvil_dataset"
cross join unnest(string_split_regex(data_use_modifier_duo_codes, '[;,]')) as modifier(code)
where access_policy_gid is not null
  and data_use_modifier_duo_codes is not null
)

select
  policy_modifier.access_policy_gid,
  policy_modifier.modifier_duo_code,
  metadata.concept_curie as data_use_modifier_concept_curie
from policy_modifier
left join "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_concept_metadata" as metadata
  on metadata.source_concept = policy_modifier.modifier_duo_code
where policy_modifier.modifier_duo_code <> ''
    );
    
  