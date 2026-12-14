with mapping_keys as (
    select
        source_system::text as source_system,
        parent_varname::text as parent_varname,
        source_text::text as source_text,
        mapped_code::text as mapped_code,
        count(*) as mapping_count
    from {{ source('gr05_enrichment', 'mapdragon_annotations_talon_gr05') }}
    group by 1, 2, 3, 4
)
select
    source_system,
    parent_varname,
    source_text,
    mapped_code,
    mapping_count
from mapping_keys
where mapping_count > 1
