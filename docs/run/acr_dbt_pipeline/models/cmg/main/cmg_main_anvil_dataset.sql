
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_main_anvil_dataset__dbt_tmp"
  
    
    as (
      
select * exclude ("consent_group") from (
select * from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_yale_src_hmb_gso_anvil_dataset"
)
    );
    
  