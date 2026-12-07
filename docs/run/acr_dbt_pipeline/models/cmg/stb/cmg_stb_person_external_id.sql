
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_person_external_id__dbt_tmp"
  
    
    as (
      select distinct
    person_gid::text as "person_person_id",
    case
    when nullif(trim(cast(subject_id as TEXT)), '') is null then null
    when nullif(trim(cast(study as TEXT)), '') is null then null
    else 'https://identifier.includedcc.org/source/' || replace(replace(replace(replace(replace(trim(cast(study as TEXT)), '%', '%25'), ' ', '%20'), '/', '%2F'), '?', '%3F'), '#', '%23') || '/person/' || replace(replace(replace(replace(replace(trim(cast(subject_id as TEXT)), '%', '%25'), ' ', '%20'), '/', '%2F'), '?', '%3F'), '#', '%23')
end::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject"
where subject_id is not null
    );
    
  