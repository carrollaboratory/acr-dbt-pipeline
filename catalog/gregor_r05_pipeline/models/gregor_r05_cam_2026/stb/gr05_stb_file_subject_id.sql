select distinct
    file_gid::text as "file_file_id" --,
    -- subject_gid::text as "subject_id_subject_id" 
    --TODO when we know how files are connected to subjects, join to the subject table in the file_inventory int model to get subject_gid.
from {{ ref('gr05_int_file_inventory') }}
where file_id is not null
