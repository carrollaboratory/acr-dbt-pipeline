
    
    

select
    source_concept as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_concept_metadata"
where source_concept is not null
group by source_concept
having count(*) > 1


