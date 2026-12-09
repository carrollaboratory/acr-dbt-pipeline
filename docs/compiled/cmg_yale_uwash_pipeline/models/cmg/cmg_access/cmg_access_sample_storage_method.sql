select
  sample_sample_id::text as "sample_sample_id",
  storage_method::text as "storage_method"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_sample_storage_method"