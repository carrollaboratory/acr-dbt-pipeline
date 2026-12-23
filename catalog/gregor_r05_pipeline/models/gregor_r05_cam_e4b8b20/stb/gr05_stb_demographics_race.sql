select distinct
    subject_gid::text as "demographics_subject_id",
    coalesce(
        {{ concept_or_source('reported_race_concept_curie', ['reported_race_mapped_code']) }},
        'snomedct:261665006'
    )::text as "race_concept_curie",
from {{ ref('gr05_int_subject') }}