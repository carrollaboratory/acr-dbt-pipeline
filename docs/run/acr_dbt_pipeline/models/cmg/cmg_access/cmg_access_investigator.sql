
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."investigator__dbt_tmp"
  
    
    as (
      -- 12/2026: empty on purpose. The CAM needs more rework (integer ids on Investigator,
-- Publication and HashDigest), so the STB data is not passed to the access stage yet.
select
  null::integer as "id",
  null::text as "name",
  null::text as "institution",
  null::text as "investigator_title",
  null::text as "email",
  null::text as "access_policy_id",
  null::text as "study_id"
where 1 = 0
    );
    
  