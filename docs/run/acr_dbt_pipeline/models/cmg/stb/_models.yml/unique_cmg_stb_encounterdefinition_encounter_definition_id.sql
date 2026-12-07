
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    encounter_definition_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_encounterdefinition"
where encounter_definition_id is not null
group by encounter_definition_id
having count(*) > 1



  
  
      
    ) dbt_internal_test