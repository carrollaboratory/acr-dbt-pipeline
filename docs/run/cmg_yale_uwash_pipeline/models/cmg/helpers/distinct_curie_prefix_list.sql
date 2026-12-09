
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."distinct_curie_prefix_list__dbt_tmp"
  
    
    as (
      with base as (
  select normalized_concept as curie
  from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_source_concepts"

  union

  select data_use_permission_duo_code as curie
  from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_anvil_dataset"

  union

  select modifier_duo_code as curie
  from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_access_policy_modifier"

  union

  select 'mesh:' || trim(mesh.id) as curie
  from read_csv('../../data/cmg_yale_uwash/enrichment/AnVIL CMG Consent, DUO and MeSH Mapping - Datasets 20261130.csv')
  cross join unnest(string_split_regex(mesh_ids, '[;,]')) as mesh(id)
  where institution in ('Yale', 'UWash')
    and mesh_ids is not null
    and trim(mesh.id) <> ''

  union

  select enumeration_code as curie
  from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."model_enums"

  union

  select concept_curie as curie
  from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."hardcoded_concepts"
)

select distinct
    curie,
    case
        when 
    regexp_matches(cast(curie as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')

          then split_part(curie, ':', 1)
        when starts_with(curie, 'MTH') then 'OMIM'
        when starts_with(curie, 'PS') then 'OMIM'
        when curie in ('1002-5','2131-1', '2028-9', '2076-8', '2106-3', '2054-5', '2135-2') THEN 'CDCREC'
        else 'snomedct'
    end as prefix
from base
where curie is not null
order by prefix, curie
    );
    
  