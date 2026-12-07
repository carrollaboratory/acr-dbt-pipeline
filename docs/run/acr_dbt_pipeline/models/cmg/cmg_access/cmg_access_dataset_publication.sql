
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."dataset_publication__dbt_tmp"
  
    
    as (
      -- 12/2026: empty on purpose. The CAM needs more rework (integer ids on Investigator,
-- Publication and HashDigest), so the STB data is not passed to the access stage yet.
select
  null::text as "dataset_dataset_id",
  null::integer as "publication_id"
where 1 = 0
    );
    
  