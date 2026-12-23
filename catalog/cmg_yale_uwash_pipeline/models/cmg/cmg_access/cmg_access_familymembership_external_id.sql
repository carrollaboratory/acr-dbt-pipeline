select
  familymembership_family_membership_id::text as "familymembership_family_membership_id",
  external_id::text as "external_id"
from {{ ref('cmg_stb_familymembership_external_id') }}
