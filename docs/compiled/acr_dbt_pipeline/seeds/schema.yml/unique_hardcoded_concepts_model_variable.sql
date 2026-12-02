
    
    

select
    model_variable as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."main"."hardcoded_concepts"
where model_variable is not null
group by model_variable
having count(*) > 1


