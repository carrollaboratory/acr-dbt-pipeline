

select value_concept_concept_curie as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subjectassertion_value_concept"
where value_concept_concept_curie is not null
  and not 
    regexp_matches(cast(value_concept_concept_curie as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')


