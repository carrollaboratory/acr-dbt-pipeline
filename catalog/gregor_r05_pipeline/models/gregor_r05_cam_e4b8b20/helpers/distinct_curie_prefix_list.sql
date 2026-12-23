with base as (
  select normalized_concept as curie
  from {{ ref('gr05_int_source_concepts') }}

  union

  select enumeration_code as curie
  from {{ ref('model_enums') }}

  union

  select concept_curie as curie
  from {{ ref('hardcoded_concepts') }}
  
  union

  select mapped_code as curie
  from {{ source('gr05_sources', 'mapdragon_annotations_talon') }}
)

select distinct
    curie,
    split_part(curie, ':', 1) as prefix
from base
where {{ regex_match('curie', uri_curie_patterns()['curie']) }}
order by prefix, curie