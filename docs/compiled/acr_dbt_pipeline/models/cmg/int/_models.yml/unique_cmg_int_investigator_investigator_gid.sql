
    
    

select
    investigator_gid as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."main_cmg"."cmg_int_investigator"
where investigator_gid is not null
group by investigator_gid
having count(*) > 1


