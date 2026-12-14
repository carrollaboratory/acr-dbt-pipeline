select distinct
  assay_gid::text as "assay_assay_id",
  {{ source_identifier_uri('sequencing_id', 'study', 'assay') }}::text as "external_id"
from {{ ref('gr05_int_sequencing') }}
where sequencing_id is not null
