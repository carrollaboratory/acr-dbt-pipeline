select distinct
    study_gid::text as "study_study_id",
    investigator_gid::text as "contact_id"
from {{ ref('cmg_int_investigator') }}
where study_gid is not null
