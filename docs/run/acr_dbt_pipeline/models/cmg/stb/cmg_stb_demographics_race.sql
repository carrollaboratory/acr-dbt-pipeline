
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_demographics_race__dbt_tmp"
  
    
    as (
      select distinct
    subject_gid::text as "demographics_subject_id",
    coalesce(
    ancestry_concept_curie, nullif(trim(cast(ancestry_mapped_code as TEXT)), ''), nullif(trim(cast(ancestry as TEXT)), ''))::text as "race_concept_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject"
where subject_id is not null
and coalesce(
    ancestry_concept_curie, nullif(trim(cast(ancestry_mapped_code as TEXT)), ''), nullif(trim(cast(ancestry as TEXT)), '')) is not null
and not regexp_full_match(trim(coalesce(ancestry_mapped_code, '')), '(?i:CDCREC:)?(2135-2|2186-5)')
    );
    
  