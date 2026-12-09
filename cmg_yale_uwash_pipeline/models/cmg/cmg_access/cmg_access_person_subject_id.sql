select
  person_person_id::text as "person_person_id",
  subject_id_subject_id::text as "subject_id_subject_id"
from {{ ref('cmg_stb_person_subject_id') }}
