





with validation_errors as (

    select
        "Assay_assay_id", "subject_id_subject_id"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_assay_subject_id"
    group by "Assay_assay_id", "subject_id_subject_id"
    having count(*) > 1

)

select *
from validation_errors


