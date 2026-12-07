
    
    

select
    encounter_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_encounter"
where encounter_id is not null
group by encounter_id
having count(*) > 1


