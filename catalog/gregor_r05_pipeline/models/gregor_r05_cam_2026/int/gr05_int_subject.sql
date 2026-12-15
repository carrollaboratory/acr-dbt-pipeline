{%- set mapping_fields = [
  'affected_status', 'sex'
] -%}
{%- set metadata_columns = [
  'concept_curie', 'concept_display', 'concept_definition', 'vocabulary_prefix',
  'fhir_system', 'concept_uri_or_curie'
] -%}


with base as ( -- join the base table to anvil_dataset
  select 
    s.ingest_provenance,
    s.affected_status,
    s.age_at_enrollment,
    s.age_at_last_observation,
    s.ancestry_detail,
    s.consent_code,
    s.datarepo_row_id,
    s.family_id,
    s.gregor_center,
    s.internal_project_id,
    s.maternal_id,
    s.missing_variant_case,
    s.missing_variant_details,
    s.subject_id,
    s.paternal_id,
    s.phenotype_description,
    s.pmid_id,
    s.prior_testing,
    s.proband_relationship,
    s.proband_relationship_detail,
    s.recontactable,
    s.reported_ethnicity,
    s.reported_race,
    s.sex,
    s.sex_detail,
    s.solve_status,
    s.twin_id,
    s.source_snapshot,
    s.source_snapshot_id,
    ad.registered_identifier,
    ad.study,
    ad.consent_group,
    ad.study_gid,
    ad.access_policy_gid,
    ad.study_id_descriptor,
    ad.access_policy_descriptor,
    ad.snapshot_url,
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
  {%- if field == 'affected_status' %}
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
