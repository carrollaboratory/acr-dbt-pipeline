
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        "Person_person_id", "subject_id_subject_id"
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_person_subject_id"
    group by "Person_person_id", "subject_id_subject_id"
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test