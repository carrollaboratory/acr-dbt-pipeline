select
  sample_sample_id::text as "sample_sample_id",
  processing::text as "processing"
from {{ ref('cmg_stb_sample_processing') }}
