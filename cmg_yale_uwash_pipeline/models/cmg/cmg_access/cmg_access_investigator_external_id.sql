-- 12/2026: empty on purpose. The CAM needs more rework (integer ids on Investigator,
-- Publication and HashDigest), so the STB data is not passed to the access stage yet.
select
  null::integer as "investigator_id",
  null::text as "external_id"
where 1 = 0
