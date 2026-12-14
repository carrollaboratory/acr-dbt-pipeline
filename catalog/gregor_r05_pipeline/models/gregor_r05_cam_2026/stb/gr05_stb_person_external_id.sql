select distinct
    person_gid::text as "person_person_id",
    {{ source_identifier_uri('subject_id', 'study', 'person') }}::text as "external_id"
from {{ ref('gr05_int_subject') }}
where subject_id is not null
