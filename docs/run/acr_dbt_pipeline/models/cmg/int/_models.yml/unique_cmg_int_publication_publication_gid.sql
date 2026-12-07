
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    publication_gid as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_int_publication"
where publication_gid is not null
group by publication_gid
having count(*) > 1



  
  
      
    ) dbt_internal_test