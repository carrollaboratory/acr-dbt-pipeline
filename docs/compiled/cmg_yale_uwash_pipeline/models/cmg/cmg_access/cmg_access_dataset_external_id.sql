select
  dataset_dataset_id::text as "dataset_dataset_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_dataset_external_id"