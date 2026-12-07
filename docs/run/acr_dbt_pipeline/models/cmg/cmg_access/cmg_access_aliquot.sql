
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."aliquot__dbt_tmp"
  
    
    as (
      select
  aliquot_id::text as "aliquot_id",
  sample_id::text as "sample_id",
  availability_status::text as "availability_status",
  quantity_number::text as "quantity_number",
  quantity_unit::text as "quantity_unit",
  concentration_number::text as "concentration_number",
  concentration_unit::text as "concentration_unit",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_aliquot"
    );
    
  