select distinct
    study_gid::text as "study_study_id",
    investigator_gid::text as "principal_investigator_id"
from "acr_dbt_pipeline"."main_cmg"."cmg_int_investigator"
where study_gid is not null