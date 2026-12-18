select
  sample_sample_id::text as "sample_sample_id",
  processing::text as "processing"
from {{ ref('gr05_stb_sample_processing') }}
