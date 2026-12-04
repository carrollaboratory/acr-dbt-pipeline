select
  assay_assay_id::text as "assay_assay_id",
  sample_id_sample_id::text as "sample_id_sample_id"
from {{ ref('cmg_stb_assay_sample_id') }}
