
    
    

with all_values as (

    select
        sex as value_field,
        count(*) as n_records

    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_demographics"
    group by sex

)

select *
from all_values
where value_field not in (
    'snomedct:248152002','snomedct:248153007','snomedct:261665006','snomedct:74964007'
)


