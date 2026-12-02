select distinct
    investigator_gid::text as "id",
    investigator_name::text as "name",
    institution::text as "institution",
    investigator_title::text as "investigator_title",
    email::text as "email",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_int_investigator"
where study_gid is not null