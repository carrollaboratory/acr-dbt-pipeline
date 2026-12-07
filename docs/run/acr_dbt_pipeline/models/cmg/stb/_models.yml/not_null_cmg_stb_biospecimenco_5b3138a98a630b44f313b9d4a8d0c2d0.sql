
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select biospecimencollection_biospecimen_collection_id
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_biospecimencollection_external_id"
where biospecimencollection_biospecimen_collection_id is null



  
  
      
    ) dbt_internal_test