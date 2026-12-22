with base as (
select
  fi.ingest_provenance,
  fi.content_type,
  fi.crc32c,
  fi.datarepo_row_id,
  fi.file_id,
  fi.file_ref,
  fi.full_extension,
  fi.md5_hash,
  fi.name,
  fi.path,
  fi.size_in_bytes,
  fi.source_snapshot,
  fi.source_snapshot_id,
  fi.uri,
  {{ generate_md5_global_id(prefix='fi', descriptor=['fi.file_id','ad.consent_group']) }}::text as file_gid,
  {{ generate_descriptor_for_analysis(prefix='fi', descriptor=['fi.file_id','ad.consent_group']) }}::text as file_id_descriptor,
  access_policy_gid,
  study_gid,
  study
from {{ ref('gr05_main_file_inventory') }} fi
left join {{ ref('gr05_int_anvil_dataset') }} ad
  on ad.source_snapshot_id = fi.source_snapshot_id
)

select
  base.*
from base
