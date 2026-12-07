
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_main_subject__dbt_tmp"
  
    
    as (
      
select * from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_yale_src_hmb_gso_subject"
union all by name
select
  cast(null as varchar) as "dbgap_study_id",
  cast(null as varchar) as "phenotype_description",
  cast(null as varchar) as "congenital_status",
  cast(null as varchar) as "dbgap_subject_id",
  cast(null as varchar) as "pmid_id",
  cast(null as varchar) as "solve_state",
  cast(null as varchar) as "prior_testing",
  cast(null as varchar) as "age_at_last_observation",
  cast(null as varchar) as "twin_id",
  cast(null as varchar) as "sample_id",
  cast(null as varchar) as "sequencing_center"
where false
    );
    
  