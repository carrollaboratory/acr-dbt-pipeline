





with validation_errors as (

    select
        studymetadata_study_id, study_design_concept_curie
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."studymetadata_study_design"
    group by studymetadata_study_id, study_design_concept_curie
    having count(*) > 1

)

select *
from validation_errors


