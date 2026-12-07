
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_file_subject_id__dbt_tmp"
  
    
    as (
      select distinct
    file_gid::text as "file_file_id",
    subject_gid::text as "subject_id_subject_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_file_inventory"
where file_id is not null
    );
    
  