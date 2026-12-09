select
  study_study_id::text as "study_study_id",
  funding_source::text as "funding_source"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_study_funding_source"