select
  file_file_id::text as "file_file_id",
  hash_id::text as "hash_id" -- CAMv0.2.2 dtype: integer
from {{ ref('cmg_stb_file_hash') }}
