select distinct
    subject_gid::text as "subject_subject_id",
    {{ source_identifier_uri('subject_id', 'study', 'subject') }}::text as "external_id"
from {{ ref('gr05_int_subject') }}
