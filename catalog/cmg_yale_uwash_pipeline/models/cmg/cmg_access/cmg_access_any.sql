select id::integer as "id"
from {{ ref('cmg_stb_any') }}
