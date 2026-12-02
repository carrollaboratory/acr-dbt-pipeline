with modifier_count as (
select
    access_policy_gid,
    count(*) as modifier_count,
    min(data_use_modifier_concept_curie) as single_modifier_concept_curie
from {{ ref('cmg_int_access_policy_modifier') }}
group by access_policy_gid
)

select distinct
    ad.access_policy_gid::text as "access_policy_id",
    {{ normalize_curie('ad.study', default_prefix='dbgap', alias_column='synonym') }}::text as "data_use_accession",
    {{ concept_or_source('ad.data_use_permission_concept_curie', ['ad.data_use_permission_duo_code']) }}::text as "data_use_permission",
    case
        when nullif(trim(ad.data_use_modifier_duo_codes), '') is null then null
        when mc.modifier_count = 1 and mc.single_modifier_concept_curie is not null then mc.single_modifier_concept_curie
        else trim(ad.data_use_modifier_duo_codes)
    end::text as "data_use_modifier",
    ad.disease_limitation::text as "disease_limitation",
    cast(null as text) as "access_description",
    cast(null as text) as "website"
from {{ ref('cmg_int_anvil_dataset') }} as ad
left join modifier_count as mc
    on mc.access_policy_gid = ad.access_policy_gid
where ad.access_policy_gid is not null
