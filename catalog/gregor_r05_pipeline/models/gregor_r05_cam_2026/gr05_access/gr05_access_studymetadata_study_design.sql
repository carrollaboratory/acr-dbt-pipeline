select
  studymetadata_study_id::text as "studymetadata_study_id",
  study_design_concept_curie::text as "study_design_concept_curie"
from {{ ref('gr05_stb_studymetadata_study_design') }}
