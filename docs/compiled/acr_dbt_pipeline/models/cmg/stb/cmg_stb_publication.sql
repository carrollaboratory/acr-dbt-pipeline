select distinct
    publication_gid::text as "id",
    bibliographic_reference::text as "bibliographic_reference",
    website::text as "website",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_publication"
where study_gid is not null