
    
    

select
    study_gid as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_study"
where study_gid is not null
group by study_gid
having count(*) > 1


