with policy_modifier as (
select distinct
  access_policy_gid,
  study,
  consent_group,
  trim(modifier.code)::text as modifier_duo_code
from {{ ref('cmg_int_anvil_dataset') }}
cross join unnest(string_split_regex(data_use_modifier_duo_codes, '[;,]')) as modifier(code)
where access_policy_gid is not null
  and data_use_modifier_duo_codes is not null
)

select
  policy_modifier.access_policy_gid,
  policy_modifier.study,
  policy_modifier.consent_group,
  policy_modifier.modifier_duo_code,
  metadata.concept_curie as data_use_modifier_concept_curie,
  metadata.concept_display as data_use_modifier_concept_display,
  metadata.concept_definition as data_use_modifier_concept_definition,
  metadata.vocabulary_prefix as data_use_modifier_vocabulary_prefix
from policy_modifier
left join {{ ref('cmg_int_concept_metadata') }} as metadata
  on metadata.source_concept = policy_modifier.modifier_duo_code
where policy_modifier.modifier_duo_code <> ''
