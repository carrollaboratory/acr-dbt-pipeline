
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select study_design_concept_curie
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_studymetadata_study_design"
where study_design_concept_curie is null



  
  
      
    ) dbt_internal_test