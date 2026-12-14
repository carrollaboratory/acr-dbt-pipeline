select distinct
    subject_gid::text as "demographics_subject_id",
    {{ concept_or_source('ancestry_concept_curie', ['ancestry_mapped_code', 'ancestry']) }}::text as "race_concept_curie"
from {{ ref('gr05_int_subject') }}
where subject_id is not null
and {{ concept_or_source('ancestry_concept_curie', ['ancestry_mapped_code', 'ancestry']) }} is not null
and not regexp_full_match(trim(coalesce(ancestry_mapped_code, '')), '(?i:CDCREC:)?(2135-2|2186-5)')
