
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  

select data_use_permission_duo_code as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."study_policy_defaults"
where data_use_permission_duo_code is not null
  and not 
    regexp_matches(cast(data_use_permission_duo_code as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')



  
  
      
    ) dbt_internal_test