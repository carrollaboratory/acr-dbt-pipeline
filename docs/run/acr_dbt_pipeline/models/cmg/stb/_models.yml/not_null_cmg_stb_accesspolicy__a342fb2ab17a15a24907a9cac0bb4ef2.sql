
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select data_use_modifier
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_accesspolicy_data_use_modifier"
where data_use_modifier is null



  
  
      
    ) dbt_internal_test