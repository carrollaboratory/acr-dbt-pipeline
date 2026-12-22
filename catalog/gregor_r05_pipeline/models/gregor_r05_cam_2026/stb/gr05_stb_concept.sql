{{ config(materialized='table') }}

select
    concept_curie::text as concept_curie,
    concept_id::int AS concept_id,  
    vocabulary_prefix::text as vocabulary_prefix,
    concept_code::text as concept_code,
    display::text as display,
    definition::text as definition
from {{ ref('gr05_int_concepts') }}
