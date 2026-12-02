
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."cmg_stb_file_subject_id__dbt_tmp"
  
    
    as (
      select distinct
    file_gid::text as "file_file_id",
    subject_gid::text as "subject_id_subject_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_int_file_inventory"
where file_id is not null
and subject_id is not null
-- A populated subject_id, and null subject_gid occurs when there are 
-- file subject_ids that are not in the subject table (for that snapshot).
and subject_gid is not null
    );
    
  