
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subject_external_id__dbt_tmp"
  
    
    as (
      select distinct
    subject_gid::text as "subject_subject_id",
    case
    when nullif(trim(cast(subject_id as TEXT)), '') is null then null
    when nullif(trim(cast(study as TEXT)), '') is null then null
    else 'https://identifier.includedcc.org/source/' || replace(replace(replace(replace(replace(trim(cast(study as TEXT)), '%', '%25'), ' ', '%20'), '/', '%2F'), '?', '%3F'), '#', '%23') || '/subject/' || replace(replace(replace(replace(replace(trim(cast(subject_id as TEXT)), '%', '%25'), ' ', '%20'), '/', '%2F'), '?', '%3F'), '#', '%23')
end::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject"
    );
    
  