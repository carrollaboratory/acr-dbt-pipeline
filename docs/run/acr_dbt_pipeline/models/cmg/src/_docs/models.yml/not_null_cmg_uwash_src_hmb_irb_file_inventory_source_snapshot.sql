
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select source_snapshot
from "acr_dbt_pipeline"."cmg_yale_uwash_hmb_irb_dev"."cmg_uwash_src_hmb_irb_file_inventory"
where source_snapshot is null



  
  
      
    ) dbt_internal_test