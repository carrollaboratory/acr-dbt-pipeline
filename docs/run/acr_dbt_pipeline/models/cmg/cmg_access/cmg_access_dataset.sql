
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."dataset__dbt_tmp"
  
    
    as (
      select
  dataset_id::text as "dataset_id",
  name::text as "name",
  description::text as "description",
  do_id::text as "do_id",
  data_collection_start::text as "data_collection_start",
  data_collection_end::text as "data_collection_end",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_dataset"
    );
    
  