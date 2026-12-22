select
  sample_sample_id::text as "sample_sample_id",
  storage_method::text as "storage_method"
from {{ ref('gr05_stb_sample_storage_method') }}
