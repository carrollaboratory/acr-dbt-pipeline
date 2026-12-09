
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  with mapping_keys as (
    select
        source_system::text as source_system,
        parent_varname::text as parent_varname,
        source_text::text as source_text,
        mapped_code::text as mapped_code,
        count(*) as mapping_count
    from read_csv('../../data/cmg_yale_uwash/enrichment/mapdragon_annotations_talon.csv')
    group by 1, 2, 3, 4
)
select
    source_system,
    parent_varname,
    source_text,
    mapped_code,
    mapping_count
from mapping_keys
where mapping_count > 1
  
  
      
    ) dbt_internal_test