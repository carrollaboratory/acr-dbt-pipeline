
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subjectassertion_value_concept__dbt_tmp"
  
    
    as (
      select
    assertion_id::text as "subjectassertion_assertion_id",
    coalesce(
    value_concept_curie, nullif(trim(cast(value_concept_source as TEXT)), ''))::text as "value_concept_concept_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject_assertions"
where coalesce(
    value_concept_curie, nullif(trim(cast(value_concept_source as TEXT)), '')) is not null
    );
    
  