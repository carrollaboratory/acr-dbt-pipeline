
    
    

select
    publication_gid as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_publication"
where publication_gid is not null
group by publication_gid
having count(*) > 1


