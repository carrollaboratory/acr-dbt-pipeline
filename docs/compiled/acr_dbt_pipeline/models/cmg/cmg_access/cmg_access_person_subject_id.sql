select
  person_person_id::text as "person_person_id",
  subject_id_subject_id::text as "subject_id_subject_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_person_subject_id"