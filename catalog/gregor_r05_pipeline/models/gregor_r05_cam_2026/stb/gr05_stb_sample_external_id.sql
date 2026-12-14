select distinct
    sample_gid::text as "sample_sample_id",
    {{ source_identifier_uri('sample_id', 'study', 'sample') }}::text as "external_id"
from {{ ref('gr05_int_sample') }}
where sample_id is not null
