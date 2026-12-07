
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."study__dbt_tmp"
  
    
    as (
      select
  parent_study::text as "parent_study",
  study_title::text as "study_title",
  study_code::text as "study_code",
  study_short_name::text as "study_short_name",
  study_description::text as "study_description",
  website::text as "website",
  acknowledgments::text as "acknowledgments",
  citation_statement::text as "citation_statement",
  do_id::text as "do_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_study"
    );
    
  