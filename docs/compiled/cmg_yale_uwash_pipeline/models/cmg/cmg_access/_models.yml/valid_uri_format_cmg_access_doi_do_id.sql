

select do_id as value_to_check
from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."doi"
where do_id is not null
  and not 
    regexp_matches(cast(do_id as TEXT), '^([a-z][a-z0-9+.-]*://[^\s/][^\s]*|urn:[^\s]+)$')


