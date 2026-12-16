with policy_source as (
select distinct
  ad.access_policy_gid,
  ad.access_policy_id_descriptor,
  ad.study,
  ad.consent_group,
  ad.data_use_permission_duo_code,
  permission.concept_curie as data_use_permission_concept_curie,
  nullif(trim(sup.disease_shortcode), '') as disease_limitation_source_code,
  nullif(trim(ad.disease_limitation), '') as disease_limitation_source_text,
  nullif(trim(sup.mesh_ids), '') as mesh_ids,
  list_filter(list_transform(string_split_regex(sup.mesh_ids, '[;,]'), x -> trim(x)), x -> x <> '') as mesh_id_list
from {{ ref('gr05_int_anvil_dataset') }} as ad
left join {{ source('gr05_sources', 'consent_mapping_datasets') }} as sup
  on sup.snapshot_url = ad.snapshot_url
left join {{ ref('gr05_int_concept_metadata') }} as permission
  on permission.source_concept = ad.data_use_permission_duo_code
where ad.access_policy_gid is not null
)


select
  access_policy_gid,
  access_policy_id_descriptor,
  study,
  consent_group,
  data_use_permission_duo_code,
  data_use_permission_concept_curie,
  disease_limitation_source_code,
  disease_limitation_source_text,
  case
    when mesh_ids is null then null
    when len(mesh_id_list) = 1 then 'mesh:' || mesh_id_list[1]
    else mesh_ids
  end as disease_limitation_concept
from policy_source
