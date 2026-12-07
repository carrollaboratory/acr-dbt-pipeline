
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."file__dbt_tmp"
  
    
    as (
      select
  file_id::text as "file_id",
  file_content_access_policy_id::text as "file_content_access_policy_id",
  filename::text as "filename",
  file_extension::text as "file_extension",
  data_category::text as "data_category",
  data_type::text as "data_type",
  format::text as "format",
  try_cast(size as integer) as "size",
  internal_uri::text as "internal_uri",
  release_uri::text as "release_uri",
  drs_uri::text as "drs_uri",
  storage_class::text as "storage_class",
  availability::text as "availability",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_file"
    );
    
  