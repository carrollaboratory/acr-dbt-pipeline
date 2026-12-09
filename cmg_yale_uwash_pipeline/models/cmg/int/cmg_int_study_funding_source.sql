
select distinct
  st.study_gid,
  fs.study::text as study_source,
  fs.funding_source::text as funding_source
from {{ source('cmg_enrichment', 'cmg_src_study_funding_source') }} as fs
left join {{ ref('cmg_int_study') }} as st
  on trim(fs.study) = st.study
