select
  dataset_dataset_id::text as "dataset_dataset_id",
  publication_id::integer as "publication_id"
from {{ ref('gr05_stb_dataset_publication') }}
