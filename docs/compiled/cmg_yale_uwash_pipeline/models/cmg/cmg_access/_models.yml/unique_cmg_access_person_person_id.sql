
    
    

select
    person_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."person"
where person_id is not null
group by person_id
having count(*) > 1


