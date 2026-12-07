
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    biospecimen_collection_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_biospecimencollection"
where biospecimen_collection_id is not null
group by biospecimen_collection_id
having count(*) > 1



  
  
      
    ) dbt_internal_test