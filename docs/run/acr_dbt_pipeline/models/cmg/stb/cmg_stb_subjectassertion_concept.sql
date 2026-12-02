
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."cmg_stb_subjectassertion_concept__dbt_tmp"
  
    
    as (
      

select
    assertion_id::text as "subjectassertion_assertion_id",
    coalesce(
    concept_curie, nullif(trim(cast(mapped_code as TEXT)), ''), nullif(trim(cast(concept_source as TEXT)), ''))::text as "concept_concept_curie"
from "acr_dbt_pipeline"."main_cmg"."cmg_int_subject_assertions"
where coalesce(
    concept_curie, nullif(trim(cast(mapped_code as TEXT)), ''), nullif(trim(cast(concept_source as TEXT)), '')) is not null
    );
    
  