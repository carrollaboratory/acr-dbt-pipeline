
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        subjectassertion_assertion_id, value_concept_concept_curie
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subjectassertion_value_concept"
    group by subjectassertion_assertion_id, value_concept_concept_curie
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test