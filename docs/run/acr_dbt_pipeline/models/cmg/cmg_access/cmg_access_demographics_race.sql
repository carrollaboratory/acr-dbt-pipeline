
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."demographics_race__dbt_tmp"
  
    
    as (
      select
  demographics_subject_id::text as "demographics_subject_id",
  race_concept_curie::text as "race_concept_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_demographics_race"
where case when race_concept_curie in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then race_concept_curie end is not null
    );
    
  