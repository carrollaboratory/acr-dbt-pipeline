
    
    

select
    file_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_file"
where file_id is not null
group by file_id
having count(*) > 1


