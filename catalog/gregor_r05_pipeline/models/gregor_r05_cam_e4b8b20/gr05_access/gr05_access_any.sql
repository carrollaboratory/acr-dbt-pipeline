select id::integer as "id"
from {{ ref('gr05_stb_any') }}
