
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    aliquot_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."aliquot"
where aliquot_id is not null
group by aliquot_id
having count(*) > 1



  
  
      
    ) dbt_internal_test