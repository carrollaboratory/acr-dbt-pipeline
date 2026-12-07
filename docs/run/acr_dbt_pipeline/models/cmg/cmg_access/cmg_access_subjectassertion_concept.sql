
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subjectassertion_concept__dbt_tmp"
  
    
    as (
      select
  subjectassertion_assertion_id::text as "subjectassertion_assertion_id",
  concept_concept_curie::text as "concept_concept_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subjectassertion_concept"
where case when concept_concept_curie in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then concept_concept_curie end is not null
    );
    
  