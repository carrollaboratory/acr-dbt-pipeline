select
  demographics_subject_id::text as "demographics_subject_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_demographics_external_id"