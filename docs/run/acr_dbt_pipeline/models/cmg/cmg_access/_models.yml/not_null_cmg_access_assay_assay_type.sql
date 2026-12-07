
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select assay_type
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay"
where assay_type is null



  
  
      
    ) dbt_internal_test