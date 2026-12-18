select distinct
    study_gid::text as "study_study_id",
    program::text as "program"
from {{ ref('gr05_int_study') }}
