
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_familymembership__dbt_tmp"
  
    
    as (
      -- Derive the same family gid from family_id without joining the family model.
select distinct
    'fm' || '-' || md5(coalesce(nullif(replace(regexp_replace(trim(cast(family_id as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(subject_id as text)), '\s+', ' ', 'g'), '|', '/|'), ''), '') || '|' || coalesce(nullif(replace(regexp_replace(trim(cast(consent_group as text)), '\s+', ' ', 'g'), '|', '/|'), ''), ''))::text as "family_membership_id",
    'fy' || '-' || md5(coalesce(nullif(replace(regexp_replace(trim(cast(family_id as text)), '\s+', ' ', 'g'), '|', '/|'), ''), ''))::text as "family_id",
    subject_gid::text as "subject_id",
    coalesce(
    proband_relationship_concept_curie, nullif(trim(cast(proband_relationship_mapped_code as TEXT)), ''), nullif(trim(cast(proband_relationship as TEXT)), ''))::text as "family_role",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject"
where subject_id is not null
and family_id is not null
    );
    
  