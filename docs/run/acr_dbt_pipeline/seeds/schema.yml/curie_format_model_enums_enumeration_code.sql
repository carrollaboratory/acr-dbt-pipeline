
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  

select enumeration_code as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."model_enums"
where enumeration_code is not null
  and not 
    regexp_matches(cast(enumeration_code as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')



  
  
      
    ) dbt_internal_test