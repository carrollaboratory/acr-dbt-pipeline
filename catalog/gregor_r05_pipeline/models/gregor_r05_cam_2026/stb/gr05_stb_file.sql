select distinct
    file_gid::text as "file_id",
    access_policy_gid::text as "file_content_access_policy_id",
    name::text as "filename",
    full_extension::text as "file_extension",
    cast(null as text) as "data_category",
    cast(null as text) as "data_type",
    cast(null as text) as "format",
    try_cast(size_in_bytes as integer)::integer as "size",
    uri::text as "internal_uri",
    cast(null as text) as "release_uri",
    cast(null as text) as "drs_uri",
    cast(null as text) as "storage_class",
    cast(null as text) as "availability",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id" -- TODO: study_gid is not in the int file_inventory table. 
from {{ ref('gr05_int_file_inventory') }}
where file_id is not null
