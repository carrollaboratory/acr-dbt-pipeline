
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_study__dbt_tmp"
  
    
    as (
      select distinct
    cast(null as text) as "parent_study",
    study_title::text as "study_title",
    study_code::text as "study_code",
    study_short_name::text as "study_short_name",
    study_description::text as "study_description",
    website::text as "website",
    acknowledgments::text as "acknowledgments",
    citation_statement::text as "citation_statement",
    cast(null as text) as "do_id",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_study"
where study_gid is not null
    );
    
  