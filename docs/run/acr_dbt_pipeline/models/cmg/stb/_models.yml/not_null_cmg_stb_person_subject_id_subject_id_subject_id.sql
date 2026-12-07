
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select subject_id_subject_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_person_subject_id"
where subject_id_subject_id is null



  
  
      
    ) dbt_internal_test