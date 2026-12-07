
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    concept_curie as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_concepts"
where concept_curie is not null
group by concept_curie
having count(*) > 1



  
  
      
    ) dbt_internal_test