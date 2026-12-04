-- Get descriptor examples and their global IDs from the CMG intermediate tables.
{% set tables = {
  'cmg_int_family': [
    'family_gid', 'family_id_descriptor',
    'study_gid', 'study_id_descriptor', 'access_policy_gid', 'access_policy_descriptor'
  ],
  'cmg_int_anvil_dataset': [
    'dataset_gid', 'dataset_id_descriptor',
    'study_gid', 'study_id_descriptor', 'access_policy_gid', 'access_policy_descriptor'
  ],
  'cmg_int_access_policy': [
    'access_policy_gid', 'access_policy_descriptor'
  ],
  'cmg_int_study': [
    'study_gid', 'study_id_descriptor', 'access_policy_gid', 'access_policy_descriptor'
  ],
  'cmg_int_subject': [
    'subject_gid', 'subject_id_descriptor', 'person_gid', 'person_id_descriptor',
    'study_gid', 'study_id_descriptor', 'access_policy_gid', 'access_policy_descriptor'
  ],
  'cmg_int_sample': [
    'sample_gid', 'sample_id_descriptor', 'subject_gid', 'subject_id_descriptor',
    'person_gid', 'person_id_descriptor', 'study_gid', 'study_id_descriptor',
    'access_policy_gid', 'access_policy_descriptor'
  ],
  'cmg_int_sequencing': [
    'assay_gid', 'assay_id_descriptor', 'sample_gid', 'sample_id_descriptor',
    'subject_gid', 'subject_id_descriptor', 'person_gid', 'person_id_descriptor',
    'study_gid', 'study_id_descriptor', 'access_policy_gid', 'access_policy_descriptor'
  ],
  'cmg_int_file_inventory': [
    'file_gid', 'file_id_descriptor', 'assay_gid', 'assay_id_descriptor',
    'sample_gid', 'sample_id_descriptor', 'subject_gid', 'subject_id_descriptor',
    'person_gid', 'person_id_descriptor', 'study_gid', 'study_id_descriptor',
    'access_policy_gid', 'access_policy_descriptor'
  ],
  'cmg_int_publication': [
    'publication_gid', 'publication_descriptor'
  ],
  'cmg_int_investigator': [
    'investigator_gid', 'investigator_descriptor'
  ]
} %}

{% for table, columns in tables.items() %}
select
  '{{ table }}' as descriptor_source_table,
  {{ columns | join(',\n  ') }}
from {{ ref(table) }}
{% if not loop.last %}union all by name{% endif %}
{% endfor %}
