
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  

select do_id as value_to_check
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_doi"
where do_id is not null
  and not 
    regexp_matches(cast(do_id as TEXT), '^10[.][0-9]{4,9}/[^\s]+$')



  
  
      
    ) dbt_internal_test