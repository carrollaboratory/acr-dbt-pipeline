
select distinct
  st.study_gid,
  fs.study::text as study_source,
  fs.funding_source::text as funding_source
from {{ source('gr05_sources', 'gr05_src_study_funding_source') }} as fs
left join {{ ref('gr05_int_study') }} as st
  on trim(fs.study) = st.study
