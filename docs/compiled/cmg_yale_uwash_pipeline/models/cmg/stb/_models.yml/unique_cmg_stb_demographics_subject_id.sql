
    
    

select
    subject_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_demographics"
where subject_id is not null
group by subject_id
having count(*) > 1


