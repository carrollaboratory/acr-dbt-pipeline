
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_study_funding_source__dbt_tmp"
  
    
    as (
      select distinct
    study_gid::text as "study_study_id",
    funding_source::text as "funding_source"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_study_funding_source"
where study_gid is not null
  and funding_source is not null
    );
    
  