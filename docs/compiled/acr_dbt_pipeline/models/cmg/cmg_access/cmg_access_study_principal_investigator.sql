select
  study_study_id::text as "study_study_id",
  principal_investigator_id::text as "principal_investigator_id" -- CAMv0.2.2 dtype: integer
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_study_principal_investigator"