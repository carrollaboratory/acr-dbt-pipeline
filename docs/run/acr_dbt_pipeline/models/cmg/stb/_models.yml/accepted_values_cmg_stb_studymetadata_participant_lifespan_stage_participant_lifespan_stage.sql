
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        participant_lifespan_stage as value_field,
        count(*) as n_records

    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_studymetadata_participant_lifespan_stage"
    group by participant_lifespan_stage

)

select *
from all_values
where value_field not in (
    'NCIT:C176390','NCIT:C199314','NCIT:C39298','NCIT:C89331','NCIT:C89344','NCIT:C89345','NCIT:C89346','NCIT:C89347','NCIT:C89885','NCIT:C89887','NCIT:C89888','NCIT:C89889','NCIT:C89890','NCIT:C90337','NCIT:C90338','NCIT:C90339','NCIT:C90340','NCIT:C99135'
)



  
  
      
    ) dbt_internal_test