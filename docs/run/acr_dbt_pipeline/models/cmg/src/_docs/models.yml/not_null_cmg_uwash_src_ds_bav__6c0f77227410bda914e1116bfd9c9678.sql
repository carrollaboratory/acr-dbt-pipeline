
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select source_snapshot_id
from "acr_dbt_pipeline"."cmg_uwash_ds_bav_irb_pub_rd_dev"."cmg_uwash_src_ds_bav_irb_pub_rd_file_inventory"
where source_snapshot_id is null



  
  
      
    ) dbt_internal_test