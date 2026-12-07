
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_main_file_inventory__dbt_tmp"
  
    
    as (
      
select * from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_yale_src_hmb_gso_file_inventory"
    );
    
  