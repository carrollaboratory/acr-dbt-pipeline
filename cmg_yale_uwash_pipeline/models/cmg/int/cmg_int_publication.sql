with study_publication as (
select distinct
  st.study_gid,
  st.access_policy_gid,
  trim(pub.bibliographic_reference)::text as bibliographic_reference,
  pub.website::text as website
from {{ source('cmg_enrichment', 'cmg_src_study_publication') }} as pub
left join {{ ref('cmg_int_study') }} as st
  on trim(pub.study) = st.study
where trim(pub.bibliographic_reference) is not null
  and trim(pub.bibliographic_reference) <> ''
)

select
  {{ generate_md5_global_id(prefix='pb', descriptor=["study_gid", "bibliographic_reference"]) }}::text as publication_gid,
  {{ generate_descriptor_for_analysis(prefix='pb', descriptor=["study_gid", "bibliographic_reference"]) }}::text as publication_descriptor,
  *
from study_publication
