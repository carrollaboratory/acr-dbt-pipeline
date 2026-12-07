
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_family__dbt_tmp"
  
    
    as (
      select distinct
  family_gid::text as "family_id",
  cast(null as text) as "family_type",
  cast(null as text) as "family_description",
  coalesce(
    consanguinity_concept_curie, nullif(trim(cast(consanguinity_mapped_code as TEXT)), ''), nullif(trim(cast(consanguinity as TEXT)), ''))::text as "consanguinity",
  cast(null as text) as "family_study_focus",
  access_policy_gid::text as "access_policy_id",
  study_gid::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_family"
where family_id is not null
    );
    
  