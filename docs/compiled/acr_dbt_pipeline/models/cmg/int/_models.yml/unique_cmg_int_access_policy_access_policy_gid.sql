
    
    

select
    access_policy_gid as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."main_cmg"."cmg_int_access_policy"
where access_policy_gid is not null
group by access_policy_gid
having count(*) > 1


