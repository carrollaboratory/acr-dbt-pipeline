

select assertion_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subjectassertion"
where assertion_id is not null
  and not (
    
      assertion_id like 'de-%' or 
      assertion_id like 'ms-%' or 
      assertion_id like 'ob-%'
  )

