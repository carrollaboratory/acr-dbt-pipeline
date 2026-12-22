select
  assay_assay_id::text as "assay_assay_id",
  subject_id_subject_id::text as "subject_id_subject_id"
from {{ ref('gr05_stb_assay_subject_id') }}
