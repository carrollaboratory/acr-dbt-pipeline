select
  dataset_dataset_id::text as "dataset_dataset_id",
  publication_id::integer as "publication_id"
from {{ ref('cmg_stb_dataset_publication') }}
