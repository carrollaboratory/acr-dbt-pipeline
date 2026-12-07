
    
    

select
    family_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_family"
where family_id is not null
group by family_id
having count(*) > 1


