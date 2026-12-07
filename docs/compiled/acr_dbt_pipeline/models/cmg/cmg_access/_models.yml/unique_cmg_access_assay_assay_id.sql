
    
    

select
    assay_id as unique_field,
    count(*) as n_records

from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay"
where assay_id is not null
group by assay_id
having count(*) > 1


