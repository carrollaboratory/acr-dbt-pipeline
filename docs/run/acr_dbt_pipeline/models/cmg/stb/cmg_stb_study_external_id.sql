
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_study_external_id__dbt_tmp"
  
    
    as (
      select distinct
    study_gid::text as "study_study_id",
    case
        when nullif(trim(cast(registered_identifier as TEXT)), '') is null then null
        when nullif(trim(cast(registered_identifier as TEXT)), '') like '%://%' or lower(nullif(trim(cast(registered_identifier as TEXT)), '')) like 'urn:%' then nullif(trim(cast(registered_identifier as TEXT)), '')
        when not (nullif(trim(cast(registered_identifier as TEXT)), '') like '%:%') and not 
    regexp_matches(cast(nullif(trim(cast(registered_identifier as TEXT)), '') as TEXT), '^phs[0-9]{6}([.]v[0-9]+[.]p[0-9]+)?$')
 then nullif(trim(cast(registered_identifier as TEXT)), '')
        else coalesce(
            (
                select max(p.prefix)
                from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."vocabulary_details" as p
                where lower(p.prefix) = lower(case when nullif(trim(cast(registered_identifier as TEXT)), '') like '%:%' then trim(split_part(nullif(trim(cast(registered_identifier as TEXT)), ''), ':', 1)) else 'dbgap' end)
                   or lower(p.synonym) = lower(case when nullif(trim(cast(registered_identifier as TEXT)), '') like '%:%' then trim(split_part(nullif(trim(cast(registered_identifier as TEXT)), ''), ':', 1)) else 'dbgap' end)
            ),
            case when nullif(trim(cast(registered_identifier as TEXT)), '') like '%:%' then trim(split_part(nullif(trim(cast(registered_identifier as TEXT)), ''), ':', 1)) else 'dbgap' end
        ) || ':' || case when nullif(trim(cast(registered_identifier as TEXT)), '') like '%:%' then trim(substr(nullif(trim(cast(registered_identifier as TEXT)), ''), strpos(nullif(trim(cast(registered_identifier as TEXT)), ''), ':') + 1)) else nullif(trim(cast(registered_identifier as TEXT)), '') end
    end
::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_anvil_dataset"
where registered_identifier is not null
    );
    
  