
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."hashdigest__dbt_tmp"
  
    
    as (
      -- 12/2026: empty on purpose. The CAM needs more rework (integer ids on Investigator,
-- Publication and HashDigest), so the STB data is not passed to the access stage yet.
select
  null::integer as "id",
  null::text as "hash_type",
  null::text as "hash_value"
where 1 = 0
    );
    
  