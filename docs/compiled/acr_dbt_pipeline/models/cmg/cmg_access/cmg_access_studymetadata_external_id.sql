select
  studymetadata_study_id::text as "studymetadata_study_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_external_id"