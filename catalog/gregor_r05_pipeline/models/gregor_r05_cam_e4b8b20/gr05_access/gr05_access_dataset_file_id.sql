select
  dataset_dataset_id::text as "dataset_dataset_id",
  file_id_file_id::text as "file_id_file_id"
from {{ ref('gr05_stb_dataset_file_id') }}
