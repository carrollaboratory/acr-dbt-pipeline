select distinct
    file_gid::text as "file_file_id",
    {{ source_identifier_uri('file_id', 'study', 'file') }}::text as "external_id"
from {{ ref('gr05_int_file_inventory') }}
where file_id is not null
