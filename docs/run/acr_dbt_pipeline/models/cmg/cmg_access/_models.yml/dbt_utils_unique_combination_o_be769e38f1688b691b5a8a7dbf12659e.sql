
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        biospecimencollection_biospecimen_collection_id, external_id
    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."biospecimencollection_external_id"
    group by biospecimencollection_biospecimen_collection_id, external_id
    having count(*) > 1

)

select *
from validation_errors



  
  
      
    ) dbt_internal_test