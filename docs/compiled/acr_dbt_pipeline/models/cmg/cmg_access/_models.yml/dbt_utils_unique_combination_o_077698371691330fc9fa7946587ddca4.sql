





with validation_errors as (

    select
        assay_assay_id, file_id_file_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay_file_id"
    group by assay_assay_id, file_id_file_id
    having count(*) > 1

)

select *
from validation_errors


