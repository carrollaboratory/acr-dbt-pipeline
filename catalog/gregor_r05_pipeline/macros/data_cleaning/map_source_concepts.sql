{% macro map_source_concepts(source_relation, mapdragon_relation) %}
with mapping_inputs as (
    select
        source.*,
        case
            when source.text_column is not null then source.normalized_text
            else source.normalized_concept
        end::text as mapping_lookup_value,
        coalesce(source.text_column, source.concept_column)::text as mapping_source_column
    from {{ source_relation }} as source
)
select
    source.*,
    case
        when mapping.source_system is not null then 'mapdragon_annotations_talon'
    end::text as mapping_relation,
    mapping.source_system::text as mapping_source_system,
    mapping.source_text::text as mapping_source_text,
    mapping.mapped_code::text as mapped_code,
    mapping.mapped_display::text as mapped_display,
    mapping.mapped_system::text as mapped_system,
    mapping.table_id::text as mapping_table_id
from mapping_inputs as source
left join {{ mapdragon_relation }} as mapping
    on mapping.parent_varname::text = source.mapping_source_column
    and mapping.source_system::text = 'https://anvilproject.org//' || source.mapping_source_column
    and mapping.source_text::text = source.mapping_lookup_value
{% endmacro %}
