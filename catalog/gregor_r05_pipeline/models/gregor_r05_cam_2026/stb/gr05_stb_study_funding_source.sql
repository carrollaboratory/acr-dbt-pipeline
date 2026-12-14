select distinct
    study_gid::text as "study_study_id",
    funding_source::text as "funding_source"
from {{ ref('gr05_int_study_funding_source') }}
where study_gid is not null
  and funding_source is not null
