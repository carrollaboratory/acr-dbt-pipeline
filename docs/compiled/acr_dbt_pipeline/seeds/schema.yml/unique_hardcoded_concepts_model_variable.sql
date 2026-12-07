
    
    

select
    model_variable as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."hardcoded_concepts"
where model_variable is not null
group by model_variable
having count(*) > 1


