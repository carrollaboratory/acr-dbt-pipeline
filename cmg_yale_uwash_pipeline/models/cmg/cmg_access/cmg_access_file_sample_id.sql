select
  file_file_id::text as "file_file_id",
  sample_id_sample_id::text as "sample_id_sample_id"
from {{ ref('cmg_stb_file_sample_id') }}
where exists (
  select 1
  from {{ ref('cmg_access_sample') }} sample
  where sample.sample_id = sample_id_sample_id
)
