
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."assay_sample_id__dbt_tmp"
  
    
    as (
      select
  assay_assay_id::text as "assay_assay_id",
  sample_id_sample_id::text as "sample_id_sample_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_assay_sample_id"
where exists (
  select 1
  from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."sample" sample
  where sample.sample_id = sample_id_sample_id
)
    );
    
  