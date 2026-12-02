select
  sample_sample_id::text as "sample_sample_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_sample_external_id"