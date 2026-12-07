





with validation_errors as (

    select
        assay_assay_id, sample_id_sample_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay_sample_id"
    group by assay_assay_id, sample_id_sample_id
    having count(*) > 1

)

select *
from validation_errors


