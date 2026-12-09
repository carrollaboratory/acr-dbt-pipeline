
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."sample_external_id__dbt_tmp"
  
    
    as (
      select
  sample_sample_id::text as "sample_sample_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_sample_external_id"
where exists (
  select 1
  from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."sample" sample
  where sample.sample_id = sample_sample_id
)
    );
    
  