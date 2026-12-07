
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."publication__dbt_tmp"
  
    
    as (
      -- 12/2026: empty on purpose. The CAM needs more rework (integer ids on Investigator,
-- Publication and HashDigest), so the STB data is not passed to the access stage yet.
select
  null::integer as "id",
  null::text as "bibliographic_reference",
  null::text as "website",
  null::text as "access_policy_id",
  null::text as "study_id"
where 1 = 0
    );
    
  