
    
    

select
    family_membership_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."familymembership"
where family_membership_id is not null
group by family_membership_id
having count(*) > 1


