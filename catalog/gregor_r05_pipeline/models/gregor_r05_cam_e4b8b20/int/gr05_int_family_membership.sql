select distinct
    {{ generate_md5_global_id(prefix='fm', descriptor=['family_id', 'subject_id', 'consent_group']) }}::text as family_membership_gid,
    {{ generate_descriptor_for_analysis(prefix='fm', descriptor=['family_id', 'subject_id', 'consent_group']) }}::text as family_membership_descriptor,
    subject_gid,
    {{ concept_or_source('proband_relationship_concept_curie', ['proband_relationship_mapped_code', 'proband_relationship']) }}::text as family_role,
    proband_relationship_concept_display,
    access_policy_gid,
    study_gid,
    family_gid
from {{ ref('gr05_int_subject') }}
left join (select family_id, family_gid from {{ ref('gr05_int_family') }}) f
using(family_id)
where subject_id is not null
    and family_id is not null
