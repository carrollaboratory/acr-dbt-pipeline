select
  id::text as "id", -- CAMv0.2.2 dtype: integer
  hash_type::text as "hash_type",
  hash_value::text as "hash_value"
from {{ ref('cmg_stb_hashdigest') }}
