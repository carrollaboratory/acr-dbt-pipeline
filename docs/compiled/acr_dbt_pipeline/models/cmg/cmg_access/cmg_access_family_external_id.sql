select
  family_family_id::text as "family_family_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_stb_family_external_id"