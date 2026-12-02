
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."cmg_stb_study_program__dbt_tmp"
  
    
    as (
      select distinct
    study_gid::text as "study_study_id",
    program::text as "program"
from "acr_dbt_pipeline"."main_cmg"."cmg_int_study"
where study_gid is not null
  and program is not null
    );
    
  