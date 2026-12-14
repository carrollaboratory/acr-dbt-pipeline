{%- set mapping_fields = [
  'affected_status', 'ancestry', 'congenital_status', 'dbgap_submission',
  'multiple_datasets', 'sex', 'phenotype_description',
  'solve_state'
] -%}
{%- set metadata_columns = [
  'concept_curie', 'concept_display', 'concept_definition', 'vocabulary_prefix',
  'fhir_system', 'concept_uri_or_curie'
] -%}
{%- set null_as = {'ancestry': 'NA NULL'} -%}


with base as ( -- join the base table to anvil_dataset
  select 
    {{ dbt_utils.star(ref('gr05_main_subject'), relation_alias='s') }},
    {{ dbt_utils.star(ref('gr05_int_anvil_dataset'), relation_alias='ad', except=['source_snapshot_id', 'source_snapshot', 'dataset_gid', 'dataset_id_descriptor', 'dataset_id', 'dataset_title', 'data_use_permission_duo_code', 'data_use_modifier_duo_codes', 'disease_limitation']) }},
    {{ generate_md5_global_id(prefix='sb', descriptor=['subject_id','consent_group']) }}::text as subject_gid,
    {{ generate_descriptor_for_analysis(prefix='sb', descriptor=['subject_id','consent_group']) }}::text as subject_id_descriptor,
    {{ generate_md5_global_id(prefix='pr', descriptor=['subject_id','consent_group']) }}::text as person_gid,
    {{ generate_descriptor_for_analysis(prefix='pr', descriptor=['subject_id','consent_group']) }}::text as person_id_descriptor,
    {{ model_enum_concept('Subject', 'subject_type', 'Participant') }}::text as subject_type_source,
    {{ hardcoded_concept('organism_type') }}::text as organism_type_source
  from {{ ref("gr05_main_subject")}} s
  left join {{ ref("gr05_int_anvil_dataset")}} ad
  using(source_snapshot_id)
  ),
{% for field in mapping_fields %}
{{ field }}_mappings as (
  {% if field == 'affected_status' %}
  select
    lower(source_text::text) as affected_status_key,
    mapped_code::text as affected_status_mapped_code,
    {% for column in metadata_columns %}
    {{ column }} as affected_status_{{ column }}{{ ',' if not loop.last }}
    {% endfor %}
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'https://anvilproject.org//affected_status'
    and source_text is not null
  {% else %}
  select
    source_text::text as {{ field }},
    mapped_code::text as {{ field }}_mapped_code,
    {% for column in metadata_columns %}
    {{ column }} as {{ field }}_{{ column }}{{ ',' if not loop.last }}
    {% endfor %}
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'https://anvilproject.org//{{ field }}'
  {% endif %}
),
{% endfor %}

-- proband_relationship requiresextra cleaning to join correctly
proband_relationship_mappings as (
  select
    {{ normalize_mapping_key('source_text', strip_trailing_number=true, typo_fixes={'materal': 'maternal'}) }} as proband_relationship_key,
    min(mapped_code::text) as proband_relationship_mapped_code,
    {% for column in metadata_columns %}
    min({{ column }}) as proband_relationship_{{ column }}{{ ',' if not loop.last }}
    {% endfor %}
  from {{ ref('gr05_int_mapdragon_annotations') }}
  where source_system = 'https://anvilproject.org//proband_relationship'
    and {{ normalize_mapping_key('source_text', strip_trailing_number=true, typo_fixes={'materal': 'maternal'}) }} is not null
  group by 1
  having count(distinct mapped_code) = 1
)

select -- join the annotations
  base.*,
  subject_type.concept_curie as subject_type_concept_curie,
  organism_type.concept_curie as organism_type_concept_curie,
  organism_type.concept_uri_or_curie as organism_type_concept_uri_or_curie,
  {% for field in mapping_fields %}
  {{ field }}_mapped_code,
  {% for column in metadata_columns %}
  {{ field }}_{{ column }},
  {% endfor %}
  {% endfor %}
  proband_relationship_mapped_code,
  {% for column in metadata_columns %}
  proband_relationship_{{ column }},
  {% endfor %}
from base
{% for field in mapping_fields %}
left join {{ field }}_mappings
  {%- if field in null_as %}
  on lower({{ field }}_mappings.{{ field }}) = lower(coalesce(base.{{ field }}, '{{ null_as[field] }}'))
  {%- elif field == 'affected_status' %}
  on {{ field }}_mappings.{{ field }}_key = lower(base.{{ field }})
  {%- else %}
  using ({{ field }})
  {%- endif %}
{% endfor %}
left join proband_relationship_mappings
  on proband_relationship_mappings.proband_relationship_key = {{ normalize_mapping_key('base.proband_relationship', strip_trailing_number=true, typo_fixes={'materal': 'maternal'}) }}
left join {{ ref('gr05_int_concept_metadata') }} as subject_type
  on subject_type.source_concept = base.subject_type_source
left join {{ ref('gr05_int_concept_metadata') }} as organism_type
  on organism_type.source_concept = base.organism_type_source
