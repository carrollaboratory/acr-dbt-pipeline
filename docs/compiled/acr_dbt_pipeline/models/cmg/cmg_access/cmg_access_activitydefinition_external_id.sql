select
  activitydefinition_activity_definition_id::text as "activitydefinition_activity_definition_id",
  external_id::text as "external_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_activitydefinition_external_id"