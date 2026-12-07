
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_main_sequencing__dbt_tmp"
  
    
    as (
      
select * from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_yale_src_hmb_gso_sequencing"
union all by name
select
  cast(null as varchar) as "capture_region_bed_file",
  cast(null as varchar) as "exome_capture_platform",
  cast(null as varchar) as "file_id"
where false
    );
    
  