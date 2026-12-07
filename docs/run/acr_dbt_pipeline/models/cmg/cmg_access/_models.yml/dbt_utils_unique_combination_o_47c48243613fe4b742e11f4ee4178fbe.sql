
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        study_study_id, principal_investigator_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."study_principal_investigator"
    group by study_study_id, principal_investigator_id
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test