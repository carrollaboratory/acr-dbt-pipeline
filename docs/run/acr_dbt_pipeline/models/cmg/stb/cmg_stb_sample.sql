
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_sample__dbt_tmp"
  
    
    as (
      select distinct
    sample_gid::text as "sample_id",
    cast(null as text) as "biospecimen_collection_id",
    cast(null as text) as "parent_sample_id",
    coalesce(
    sample_source_concept_curie, nullif(trim(cast(sample_source_mapped_code as TEXT)), ''), nullif(trim(cast(sample_source as TEXT)), ''))::text as "sample_type",
    subject_gid::text as "subject_id",
    cast(null as text) as "availability_status",
    cast(null as text) as "quantity_number",
    cast(null as text) as "quantity_unit",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_sample"
where sample_id is not null
    );
    
  