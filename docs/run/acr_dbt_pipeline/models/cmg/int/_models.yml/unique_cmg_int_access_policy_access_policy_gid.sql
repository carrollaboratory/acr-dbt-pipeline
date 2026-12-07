
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    access_policy_gid as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_access_policy"
where access_policy_gid is not null
group by access_policy_gid
having count(*) > 1



  
  
      
    ) dbt_internal_test