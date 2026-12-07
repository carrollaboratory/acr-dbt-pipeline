
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_main_workspace_attributes__dbt_tmp"
  
    
    as (
      
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_mc_workspace_attributes"
    );
    
  