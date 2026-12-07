
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subjectassertion_value_concept__dbt_tmp"
  
    
    as (
      select
  subjectassertion_assertion_id::text as "subjectassertion_assertion_id",
  value_concept_concept_curie::text as "value_concept_concept_curie"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subjectassertion_value_concept"
where case when value_concept_concept_curie in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then value_concept_concept_curie end is not null
  and subjectassertion_assertion_id in (select assertion_id from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subjectassertion")
    );
    
  