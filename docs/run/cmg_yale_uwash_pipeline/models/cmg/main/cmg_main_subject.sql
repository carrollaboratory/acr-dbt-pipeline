
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_main_subject__dbt_tmp"
  
    
    as (
      
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_gru_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_hmb_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_hmb_gso_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_hmb_irb_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_mc_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_rd_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_rared_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_bpeakd_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_thal_irb_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_gru_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_gru_irb_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_hmb_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_hmb_irb_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_ep_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_hfa_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_bdis_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_nbia_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_chdef_subject"
union all by name
select * from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_bav_irb_pub_rd_subject"
    );
    
  