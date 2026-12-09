
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select source_snapshot_id
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_bav_irb_pub_rd_workspace_attributes"
where source_snapshot_id is null



  
  
      
    ) dbt_internal_test