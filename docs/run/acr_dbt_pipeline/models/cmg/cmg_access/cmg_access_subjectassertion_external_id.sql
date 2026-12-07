
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subjectassertion_external_id__dbt_tmp"
  
    
    as (
      select
  subjectassertion_assertion_id::text as "subjectassertion_assertion_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subjectassertion_external_id"
where subjectassertion_assertion_id in (select assertion_id from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subjectassertion")
    );
    
  