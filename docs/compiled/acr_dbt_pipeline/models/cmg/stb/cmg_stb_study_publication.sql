select distinct
    study_gid::text as "study_study_id",
    publication_gid::text as "publication_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_publication"
where study_gid is not null