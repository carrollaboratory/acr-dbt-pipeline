select distinct
    subject_gid::text as "demographics_subject_id",
    {{ concept_or_source('reported_race_concept_curie', ['reported_race_mapped_code', 'reported_race']) }}::text as "race_concept_curie"
from {{ ref('gr05_int_subject') }}
where {{ concept_or_source('reported_race_concept_curie', ['reported_race_mapped_code', 'reported_race']) }} is not null