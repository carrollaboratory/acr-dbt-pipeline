select
  sample_sample_id::text as "sample_sample_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_sample_external_id') }}
where exists (
  select 1
  from {{ ref('cmg_access_sample') }} sample
  where sample.sample_id = sample_sample_id
)
