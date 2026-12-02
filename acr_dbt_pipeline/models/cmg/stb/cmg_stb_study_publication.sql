select distinct
    study_gid::text as "study_study_id",
    publication_gid::text as "publication_id"
from {{ ref('cmg_int_publication') }}
where study_gid is not null
