with policy_source as (
select distinct
  ad.access_policy_gid,
  ad.access_policy_descriptor,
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
),

missing_study_policies as (
select
  {{ generate_md5_global_id(prefix='co', descriptor=["defaults.study", "defaults.consent_group"]) }}::text as access_policy_gid,
  {{ generate_descriptor_for_analysis(prefix='co', descriptor=["defaults.study", "defaults.consent_group"], labels=["study", "consent_group"]) }}::text as access_policy_descriptor,
  defaults.study,
  defaults.consent_group,
  defaults.data_use_permission_duo_code,
  permission.concept_curie as data_use_permission_concept_curie,
  null::text as disease_limitation_source_code,
  null::text as disease_limitation_source_text,
  null::text as mesh_ids,
  null::text[] as mesh_id_list
from {{ ref('study_policy_defaults') }} as defaults
left join {{ ref('gr05_int_concept_metadata') }} as permission
  on permission.source_concept = defaults.data_use_permission_duo_code
where not exists (
  select 1
  from policy_source as policy
  where policy.study = defaults.study
    and policy.consent_group = defaults.consent_group
)
),

all_policies as (
select * from policy_source
union all
select * from missing_study_policies
)

select
  access_policy_gid,
  access_policy_descriptor,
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
from all_policies
