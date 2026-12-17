select distinct
    subject_gid::text as "subject_id",
    {{ concept_or_source('sex_concept_curie', ['sex_mapped_code', 'sex']) }}::text as "sex",
    {{ concept_or_source('reported_ethnicity_concept_curie', ['reported_ethnicity_mapped_code', 'reported_ethnicity']) }}::text as "ethnicity",
    cast(null as integer) as "age_at_last_vital_status",
    cast(null as text) as "vital_status",
    age_at_enrollment as "age_at_first_engagement",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from {{ ref('gr05_int_subject') }}