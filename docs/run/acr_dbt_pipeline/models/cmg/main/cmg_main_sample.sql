
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_main_sample__dbt_tmp"
  
    
    as (
      
select * from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_yale_src_hmb_gso_sample"
union all by name
select
  cast(null as varchar) as "participant_id",
  cast(null as varchar) as "participant_id_2",
  cast(null as varchar) as "bam"
where false
    );
    
  