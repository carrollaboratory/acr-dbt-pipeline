

select site as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."biospecimencollection"
where site is not null
  and not 
    regexp_matches(cast(site as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')


