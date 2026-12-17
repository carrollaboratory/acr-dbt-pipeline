with policy_source as (
select distinct
  ad.access_policy_gid,
  ad.access_policy_id_descriptor,
  ad.study,
  ad.consent_group,
  ad.data_use_permission_duo_code,
  permission.concept_display as access_description
from {{ ref('gr05_int_anvil_dataset') }} as ad
left join {{ source('gr05_sources', 'consent_mapping_datasets') }} as sup
  on sup.snapshot_url = ad.snapshot_url
left join {{ ref('gr05_int_concept_metadata') }} as permission
  on permission.source_concept = ad.data_use_permission_duo_code
where ad.access_policy_gid is not null
)


select
 *
from policy_source
