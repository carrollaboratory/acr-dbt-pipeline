
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    investigator_gid as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_investigator"
where investigator_gid is not null
group by investigator_gid
having count(*) > 1



  
  
      
    ) dbt_internal_test