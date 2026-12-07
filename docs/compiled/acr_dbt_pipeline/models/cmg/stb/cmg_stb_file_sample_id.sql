select distinct
    file_gid::text as "file_file_id",
    sample_gid::text as "sample_id_sample_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_file_inventory"
where file_id is not null