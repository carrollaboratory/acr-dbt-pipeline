select
  studymetadata_study_id::text as "studymetadata_study_id",
  research_domain_concept_curie::text as "research_domain_concept_curie"
from {{ ref('gr05_stb_studymetadata_research_domain') }}
