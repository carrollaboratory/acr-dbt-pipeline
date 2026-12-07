

select data_category_concept_curie as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_data_category"
where data_category_concept_curie is not null
  and not 
    regexp_matches(cast(data_category_concept_curie as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')


