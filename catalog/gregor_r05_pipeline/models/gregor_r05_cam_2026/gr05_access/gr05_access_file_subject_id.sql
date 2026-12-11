select
  file_file_id::text as "file_file_id",
  subject_id_subject_id::text as "subject_id_subject_id"
from {{ ref('gr05_stb_file_subject_id') }}
