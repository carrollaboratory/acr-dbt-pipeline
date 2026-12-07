
    
    

select
    sample_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_sample"
where sample_id is not null
group by sample_id
having count(*) > 1


