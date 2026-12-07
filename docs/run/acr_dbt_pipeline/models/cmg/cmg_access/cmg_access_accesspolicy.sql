
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."accesspolicy__dbt_tmp"
  
    
    as (
      select
  access_policy_id::text as "access_policy_id",
  data_use_accession::text as "data_use_accession",
  case when data_use_permission in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then data_use_permission end::text as "data_use_permission",
  disease_limitation_source_code::text as "disease_limitation_source_code",
  disease_limitation_source_text::text as "disease_limitation_source_text",
  disease_limitation_concept::text as "disease_limitation_concept",
  access_description::text as "access_description",
  website::text as "website"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_accesspolicy"
    );
    
  