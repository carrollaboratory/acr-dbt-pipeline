-- 12/2026: empty on purpose. The CAM needs more rework (integer ids on Investigator,
-- Publication and HashDigest), so the STB data is not passed to the access stage yet.
select
  null::text as "virtualbiorepository_vbr_id",
  null::integer as "contact_id"
where 1 = 0
