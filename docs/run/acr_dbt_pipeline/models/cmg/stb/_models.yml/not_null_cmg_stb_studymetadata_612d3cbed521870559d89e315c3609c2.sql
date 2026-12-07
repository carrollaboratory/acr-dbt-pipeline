
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select clinical_data_source_type
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_clinical_data_source_type"
where clinical_data_source_type is null



  
  
      
    ) dbt_internal_test