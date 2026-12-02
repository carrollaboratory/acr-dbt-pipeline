
    

    create  table
      "acr_dbt_pipeline"."main_cmg"."cmg_int_access_policy__dbt_tmp"
  
    
    as (
      with policy_source as (
select
  ad.access_policy_gid,
  ad.access_policy_descriptor,
  ad.study,
  ad.consent_group,
  ad.data_use_permission_duo_code,
  permission.concept_curie as data_use_permission_concept_curie,
  nullif(trim(ad.disease_limitation), '') as disease_limitation,
  nullif(trim(sup.disease_shortcode), '') as disease_shortcode,
  nullif(trim(sup.mesh_ids), '') as mesh_ids
from "acr_dbt_pipeline"."main_cmg"."cmg_int_anvil_dataset" as ad
left join read_csv('../../data/src_supplements/AnVIL CMG Consent, DUO and MeSH Mapping - Datasets 20261130.csv') as sup
  on sup.snapshot_url = ad.snapshot_url
left join "acr_dbt_pipeline"."main_cmg"."cmg_int_concept_metadata" as permission
  on permission.source_concept = ad.data_use_permission_duo_code
where ad.access_policy_gid is not null
),

mesh_ids as (
select distinct
  access_policy_gid,
  trim(mesh.id)::text as mesh_id
from policy_source
cross join unnest(string_split_regex(mesh_ids, '[;,]')) as mesh(id)
where mesh_ids is not null
),

mesh_summary as (
select
  access_policy_gid,
  count(*) filter (where mesh_id <> '') as mesh_id_count,
  min(mesh_id) filter (where mesh_id <> '') as single_mesh_id
from mesh_ids
group by access_policy_gid
),

policy as (
select
  access_policy_gid,
  min(access_policy_descriptor) as access_policy_descriptor,
  min(study) as study,
  min(consent_group) as consent_group,
  string_agg(distinct data_use_permission_duo_code, '; ') as data_use_permission_duo_code,
  string_agg(distinct data_use_permission_concept_curie, '; ') as data_use_permission_concept_curie,
  string_agg(distinct disease_shortcode, '; ') as disease_limitation_source_code,
  string_agg(distinct disease_limitation, '; ') as disease_limitation_source_text,
  string_agg(distinct mesh_ids, ' | ') as mesh_ids_source
from policy_source
group by access_policy_gid
)

select
  policy.access_policy_gid,
  policy.access_policy_descriptor,
  policy.study,
  policy.consent_group,
  policy.data_use_permission_duo_code,
  policy.data_use_permission_concept_curie,
  policy.disease_limitation_source_code,
  policy.disease_limitation_source_text,
  policy.mesh_ids_source,
  case
    when policy.mesh_ids_source is null then null
    when mesh_summary.mesh_id_count = 1 then 'mesh:' || mesh_summary.single_mesh_id
    else policy.mesh_ids_source
  end as disease_limitation_concept
from policy
left join mesh_summary
  on mesh_summary.access_policy_gid = policy.access_policy_gid
    );
    
  