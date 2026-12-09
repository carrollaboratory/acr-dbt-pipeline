

select laterality as value_to_check
from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."biospecimencollection"
where laterality is not null
  and not 
    regexp_matches(cast(laterality as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')


