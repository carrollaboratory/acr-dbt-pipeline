
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_accesspolicy__dbt_tmp"
  
    
    as (
      select distinct
    access_policy_gid::text as "access_policy_id",
    case
        when nullif(trim(cast(study as TEXT)), '') is null then null
        when nullif(trim(cast(study as TEXT)), '') like '%://%' or lower(nullif(trim(cast(study as TEXT)), '')) like 'urn:%' then nullif(trim(cast(study as TEXT)), '')
        when not (nullif(trim(cast(study as TEXT)), '') like '%:%') and not 
    regexp_matches(cast(nullif(trim(cast(study as TEXT)), '') as TEXT), '^phs[0-9]{6}([.]v[0-9]+[.]p[0-9]+)?$')
 then nullif(trim(cast(study as TEXT)), '')
        else coalesce(
            (
                select max(p.prefix)
                from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."vocabulary_details" as p
                where lower(p.prefix) = lower(case when nullif(trim(cast(study as TEXT)), '') like '%:%' then trim(split_part(nullif(trim(cast(study as TEXT)), ''), ':', 1)) else 'dbgap' end)
                   or lower(p.synonym) = lower(case when nullif(trim(cast(study as TEXT)), '') like '%:%' then trim(split_part(nullif(trim(cast(study as TEXT)), ''), ':', 1)) else 'dbgap' end)
            ),
            case when nullif(trim(cast(study as TEXT)), '') like '%:%' then trim(split_part(nullif(trim(cast(study as TEXT)), ''), ':', 1)) else 'dbgap' end
        ) || ':' || case when nullif(trim(cast(study as TEXT)), '') like '%:%' then trim(substr(nullif(trim(cast(study as TEXT)), ''), strpos(nullif(trim(cast(study as TEXT)), ''), ':') + 1)) else nullif(trim(cast(study as TEXT)), '') end
    end
::text as "data_use_accession",
    coalesce(
    data_use_permission_concept_curie, nullif(trim(cast(data_use_permission_duo_code as TEXT)), ''))::text as "data_use_permission",
    disease_limitation_source_code::text as "disease_limitation_source_code",
    disease_limitation_source_text::text as "disease_limitation_source_text",
    disease_limitation_concept::text as "disease_limitation_concept",
    cast(null as text) as "access_description",
    cast(null as text) as "website"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_access_policy"
    );
    
  