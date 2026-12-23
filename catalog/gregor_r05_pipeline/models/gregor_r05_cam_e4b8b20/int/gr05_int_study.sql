with distinct_study as (
  select distinct
    study_gid,
    study_id_descriptor,
    registered_identifier
  from {{ ref('gr05_int_anvil_dataset') }}
  )


select
    * ,
from distinct_study
left join {{ source('gr05_sources', 'gr05_src_study') }} -- join dbgap metadata
using(registered_identifier)
left join (select access_policy_gid, access_policy_id_descriptor, study, consent_group from {{ ref('gr05_int_access_policy') }})
using(consent_group)