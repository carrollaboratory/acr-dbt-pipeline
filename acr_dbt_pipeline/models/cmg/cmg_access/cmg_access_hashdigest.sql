select
  id::integer as "id",
  hash_type::text as "hash_type",
  hash_value::text as "hash_value"
from {{ ref('cmg_stb_hashdigest') }}
