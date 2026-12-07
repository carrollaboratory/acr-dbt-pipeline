
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        clinical_data_source_type as value_field,
        count(*) as n_records

    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_clinical_data_source_type"
    group by clinical_data_source_type

)

select *
from all_values
where value_field not in (
    'CAMO:0000014','CAMO:0000010','CAMO:0000011','CAMO:0000012','CAMO:0000013'
)



  
  
      
    ) dbt_internal_test