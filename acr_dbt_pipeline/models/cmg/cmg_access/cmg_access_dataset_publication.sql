select
  dataset_dataset_id::text as "dataset_dataset_id",
  publication_id::text as "publication_id" -- CAMv0.2.2 dtype: integer
from {{ ref('cmg_stb_dataset_publication') }}
