





with validation_errors as (

    select
        "Dataset_dataset_id", "publication_id"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_dataset_publication"
    group by "Dataset_dataset_id", "publication_id"
    having count(*) > 1

)

select *
from validation_errors


