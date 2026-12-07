
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        asserter_type as value_field,
        count(*) as n_records

    from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subjectassertion"
    group by asserter_type

)

select *
from all_values
where value_field not in (
    'CAMO:0000016','CAMO:0000017','CAMO:0000018','CAMO:0000019','CAMO:0000020','CAMO:0000021'
)



  
  
      
    ) dbt_internal_test