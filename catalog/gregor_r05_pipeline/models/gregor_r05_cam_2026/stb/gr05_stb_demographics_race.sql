select distinct
    subject_gid::text as "demographics_subject_id",
    null::text as "race_concept_curie"  -- TODO: Could harmonize this using the raw family data.Use the macro - see stb_demographics_race in the cmg ahrmonization
from {{ ref('gr05_int_subject') }}
where subject_id is not null
-- TODO extra filters here in the cmg harmonization file
