select
  dataset_dataset_id::text as "dataset_dataset_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_dataset_external_id') }}
