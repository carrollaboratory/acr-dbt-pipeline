select
  assay_assay_id::text as "assay_assay_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_assay_external_id"