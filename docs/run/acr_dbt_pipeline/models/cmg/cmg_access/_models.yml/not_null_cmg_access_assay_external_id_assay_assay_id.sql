
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select assay_assay_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay_external_id"
where assay_assay_id is null



  
  
      
    ) dbt_internal_test