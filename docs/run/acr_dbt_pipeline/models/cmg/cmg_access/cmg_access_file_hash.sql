
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."file_hash__dbt_tmp"
  
    
    as (
      -- 12/2026: empty on purpose. The CAM needs more rework (integer ids on Investigator,
-- Publication and HashDigest), so the STB data is not passed to the access stage yet.
select
  null::text as "file_file_id",
  null::integer as "hash_id"
where 1 = 0
    );
    
  