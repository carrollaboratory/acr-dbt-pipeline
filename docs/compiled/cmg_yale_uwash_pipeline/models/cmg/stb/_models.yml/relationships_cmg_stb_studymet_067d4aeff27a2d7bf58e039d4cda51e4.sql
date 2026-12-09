
    
    

with child as (
    select "StudyMetadata_study_id" as from_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_studymetadata_participant_lifespan_stage"
    where "StudyMetadata_study_id" is not null
),

parent as (
    select "study_id" as to_field
    from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_studymetadata"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


