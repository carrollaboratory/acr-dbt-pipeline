
    
    

with all_values as (

    select
        availability_status as value_field,
        count(*) as n_records

    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_aliquot"
    group by availability_status

)

select *
from all_values
where value_field not in (
    'snomedct:103328004','snomedct:103329007'
)


