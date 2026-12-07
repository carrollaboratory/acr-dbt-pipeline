
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select aliquot_aliquot_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_aliquot_external_id"
where aliquot_aliquot_id is null



  
  
      
    ) dbt_internal_test