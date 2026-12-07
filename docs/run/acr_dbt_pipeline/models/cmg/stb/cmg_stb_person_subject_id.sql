
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_person_subject_id__dbt_tmp"
  
    
    as (
      select distinct
    person_gid::text as "person_person_id",
    subject_gid::text as "subject_id_subject_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject"
where subject_id is not null
    );
    
  