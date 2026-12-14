select distinct
    access_policy_gid::text as "access_policy_id",
    {{ normalize_curie('study', default_prefix='dbgap', alias_column='synonym') }}::text as "data_use_accession",
    {{ concept_or_source('data_use_permission_concept_curie', ['data_use_permission_duo_code']) }}::text as "data_use_permission",
    disease_limitation_source_code::text as "disease_limitation_source_code",
    disease_limitation_source_text::text as "disease_limitation_source_text",
    disease_limitation_concept::text as "disease_limitation_concept",
    cast(null as text) as "access_description",
    cast(null as text) as "website"
from {{ ref('gr05_int_access_policy') }}
