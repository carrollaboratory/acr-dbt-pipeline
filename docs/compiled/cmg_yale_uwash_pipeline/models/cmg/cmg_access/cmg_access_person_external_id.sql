select
  person_person_id::text as "person_person_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_person_external_id"