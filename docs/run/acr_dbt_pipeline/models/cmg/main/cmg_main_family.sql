
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_main_family__dbt_tmp"
  
    
    as (
      
select * from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_yale_src_hmb_gso_family"
union all by name
select
  cast(null as varchar) as "family_history",
  cast(null as varchar) as "pedigree_detail",
  cast(null as varchar) as "pedigree_image",
  cast(null as varchar) as "consanguinity_detail"
where false
    );
    
  