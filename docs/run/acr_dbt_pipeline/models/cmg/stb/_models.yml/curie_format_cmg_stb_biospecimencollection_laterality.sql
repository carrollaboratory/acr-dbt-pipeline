
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  

select laterality as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_biospecimencollection"
where laterality is not null
  and not 
    regexp_matches(cast(laterality as TEXT), '^[A-Za-z_][A-Za-z0-9_.-]*:[^\s/][^\s]*$')



  
  
      
    ) dbt_internal_test