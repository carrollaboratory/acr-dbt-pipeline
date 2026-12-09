select
  studymetadata_study_id::text as "studymetadata_study_id",
  research_domain_concept_curie::text as "research_domain_concept_curie"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_studymetadata_research_domain"