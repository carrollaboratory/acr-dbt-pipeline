select distinct
    access_policy_gid::text as "access_policy_id",
    {{ normalize_curie('study', default_prefix='dbgap', alias_column='synonym') }}::text as "data_use_accession",
    data_use_permission_duo_code::text as "data_use_permission",
    cast(null as text) as "disease_limitation_source_code",
    cast(null as text) as "disease_limitation_source_text",
    cast(null as text) as "disease_limitation_concept",
    access_description as "access_description",
    cast(null as text) as "website"
from {{ ref('gr05_int_access_policy') }}
