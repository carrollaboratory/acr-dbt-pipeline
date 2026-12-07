
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select encounter_encounter_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_encounter_external_id"
where encounter_encounter_id is null



  
  
      
    ) dbt_internal_test