

select spatial_qualifier as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_biospecimencollection"
where spatial_qualifier is not null
  and not 
    regexp_matches(cast(spatial_qualifier as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')


