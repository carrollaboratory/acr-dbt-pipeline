select distinct
    assay_gid::text as "assay_id",
    {{ concept_or_source('sequencing_assay_concept_curie', ['sequencing_assay_mapped_code', 'sequencing_assay']) }}::text as "assay_type",
    sequencing_assay::text as "assay_source",
    cast(null as text) as "activity_definition_id",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from {{ ref('gr05_int_sequencing') }}
where sequencing_id is not null
