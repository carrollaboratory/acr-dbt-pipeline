#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/../cmg_yale_uwash_pipeline" && pwd)"
CALLER_DIR="$PWD"

DBT_BIN="${DBT_BIN:-dbt}"
PROFILES_DIR="$PROJECT_DIR"
PROFILE=""
TARGET=""
THREADS=""
SCHEMA_PREFIX="${DBT_SCHEMA_PREFIX:-cmg}"
SCHEMA_SUFFIX="${DBT_SCHEMA_SUFFIX:-dev}"
ACCESS_SCHEMA_SUFFIX="${DBT_ACCESS_SCHEMA_SUFFIX:-cam}"
SITES=()
CONSENTS=()
COUNT_SCHEMAS=()
MODE="run"
NO_FAIL_FAST=true
FULL_REFRESH=true

usage() {
  cat <<'EOF'
Run the CMG pipeline by configured site and consent, writing each run to its own schemas.
Save each run's dev/cam table counts in its dev schema as schema_table_counts.
dbt run-operation count_schema_tables \
  --args '{"schemas":["cmg_yale_uwash_gru_dev","cmg_yale_uwash_gru_cam"],"output_schema":"cmg_yale_uwash_gru_dev"}'

Usage:
  scripts/cmg_run_consent_segments.sh [options]

Options:
  --site VALUE          Select a configured site; repeat to combine sites.
                        Accepts names such as yale or cmg_yale. Defaults to all.
  --consent VALUE       Run one consent; repeat to run each separately. Defaults to all.
  --count-schema NAME   Include an additional schema in each run's counts; repeat for more.
  --list                List configured consent values and matching snapshots.
  --dry-run             Print the dbt commands without running them.
  --schema-prefix NAME  Schema prefix (default: cmg).
  --schema-suffix NAME  Schema suffix (default: dev).
  --access-schema-suffix NAME  Access schema suffix (default: cam).
  --profiles-dir PATH   dbt profiles directory (default: cmg_yale_uwash_pipeline/).
  --profile NAME        dbt profile override.
  --target NAME         dbt target override.
  --threads COUNT       dbt thread count.
  --no-fail-fast        Continue independent dbt work after a failure.
  --full-refresh        Pass --full-refresh to dbt.
  -h, --help            Show this help.

Examples:
  scripts/cmg_run_consent_segments.sh --list
  scripts/cmg_run_consent_segments.sh --site yale --consent gru --dry-run
  scripts/cmg_run_consent_segments.sh --site yale --site uwash --consent gru
  scripts/cmg_run_consent_segments.sh --consent gru --count-schema cmg_yale_gru_dev
EOF
}

while (($#)); do
  case "$1" in
    --site)
      (($# >= 2)) || { echo "Missing value for --site" >&2; exit 2; }
      SITES+=("$2")
      shift 2
      ;;
    --consent)
      (($# >= 2)) || { echo "Missing value for --consent" >&2; exit 2; }
      CONSENTS+=("$2")
      shift 2
      ;;
    --count-schema)
      (($# >= 2)) || { echo "Missing value for --count-schema" >&2; exit 2; }
        [[ -n "$2" ]] || { echo "Empty value for --count-schema" >&2; exit 2; }
      COUNT_SCHEMAS+=("$2")
      shift 2
      ;;
    --list)
      [[ "$MODE" == "run" ]] || { echo "--list and --dry-run cannot be combined" >&2; exit 2; }
      MODE="list"
      shift
      ;;
    --dry-run)
      [[ "$MODE" == "run" ]] || { echo "--list and --dry-run cannot be combined" >&2; exit 2; }
      MODE="dry-run"
      shift
      ;;
    --schema-prefix)
      (($# >= 2)) || { echo "Missing value for --schema-prefix" >&2; exit 2; }
      SCHEMA_PREFIX="$2"
      shift 2
      ;;
    --schema-suffix)
      (($# >= 2)) || { echo "Missing value for --schema-suffix" >&2; exit 2; }
      SCHEMA_SUFFIX="$2"
      shift 2
      ;;
    --access-schema-suffix)
      (($# >= 2)) || { echo "Missing value for --access-schema-suffix" >&2; exit 2; }
      ACCESS_SCHEMA_SUFFIX="$2"
      shift 2
      ;;
    --profiles-dir)
      (($# >= 2)) || { echo "Missing value for --profiles-dir" >&2; exit 2; }
      PROFILES_DIR="$2"
      [[ "$PROFILES_DIR" = /* ]] || PROFILES_DIR="$CALLER_DIR/$PROFILES_DIR"
      shift 2
      ;;
    --profile)
      (($# >= 2)) || { echo "Missing value for --profile" >&2; exit 2; }
      PROFILE="$2"
      shift 2
      ;;
    --target)
      (($# >= 2)) || { echo "Missing value for --target" >&2; exit 2; }
      TARGET="$2"
      shift 2
      ;;
    --threads)
      (($# >= 2)) || { echo "Missing value for --threads" >&2; exit 2; }
      THREADS="$2"
      shift 2
      ;;
    --no-fail-fast)
      NO_FAIL_FAST=true
      shift
      ;;
    --full-refresh)
      FULL_REFRESH=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ "$MODE" == "list" && ${#COUNT_SCHEMAS[@]} -gt 0 ]]; then
  echo "--count-schema cannot be combined with --list" >&2
  exit 2
fi

groups="$(
  python - "$PROJECT_DIR/dbt_project.yml" "$SCHEMA_PREFIX" "$SCHEMA_SUFFIX" \
    "$ACCESS_SCHEMA_SUFFIX" "${SITES[@]}" -- "${CONSENTS[@]}" <<'PY'
import json
import re
import sys
from pathlib import Path

import yaml

project_path, schema_prefix, schema_suffix, access_schema_suffix, *selection = sys.argv[1:]
separator = selection.index("--")
requested_sites = selection[:separator]
requested_consents = selection[separator + 1:]
project = yaml.safe_load(Path(project_path).read_text())
sources = project.get("vars", {}).get("tdr_parquet_sources", {})
if not isinstance(sources, dict) or not sources:
    raise SystemExit("No vars.tdr_parquet_sources are configured.")

source_sites = []
groups = {}
for name, config in sources.items():
    site = config.get("site") if isinstance(config, dict) else None
    consent = config.get("consent") if isinstance(config, dict) else None
    if not isinstance(site, str) or not site.strip():
        raise SystemExit(f"Snapshot {name!r} has no configured site.")
    if not isinstance(consent, str) or not consent.strip():
        raise SystemExit(f"Snapshot {name!r} has no configured consent value.")
    site = site.strip()
    if site not in source_sites:
        source_sites.append(site)
    groups.setdefault(consent.strip(), []).append((name, site))

site_aliases = {site.removeprefix("cmg_"): site for site in source_sites}
requested_site_set = set()
for requested_site in requested_sites:
    site = requested_site if requested_site in source_sites else site_aliases.get(requested_site)
    if site is None:
        raise SystemExit(
            f"Unknown site {requested_site!r}. Configured sites: "
            + ", ".join(source_sites)
        )
    requested_site_set.add(site)
selected_sites = (
    [site for site in source_sites if site in requested_site_set]
    if requested_sites
    else source_sites
)

scoped_groups = {
    consent: [(name, site) for name, site in entries if site in selected_sites]
    for consent, entries in groups.items()
}
scoped_groups = {consent: entries for consent, entries in scoped_groups.items() if entries}
selected = list(dict.fromkeys(requested_consents)) if requested_consents else sorted(scoped_groups)
unknown = [consent for consent in selected if consent not in scoped_groups]
if unknown:
    raise SystemExit(
        "No snapshots match consent value(s) for the selected site(s): "
        + ", ".join(unknown)
        + ". Use --list with the selected site scope to see available values."
    )

prefix = re.sub(r"[^a-z0-9_]+", "_", schema_prefix.lower()).strip("_")
suffix = re.sub(r"[^a-z0-9_]+", "_", schema_suffix.lower()).strip("_")
access_suffix = re.sub(r"[^a-z0-9_]+", "_", access_schema_suffix.lower()).strip("_")
if not prefix or not suffix or not access_suffix:
    raise SystemExit("Schema prefix and suffixes must produce valid names.")

for consent in selected:
    entries = scoped_groups[consent]
    selected_names = [name for name, _ in entries]
    run_sites = [site for site in selected_sites if any(entry_site == site for _, entry_site in entries)]
    site_scope = "_".join(site.removeprefix("cmg_") for site in run_sites)
    slug = re.sub(r"[^a-z0-9_]+", "_", consent.lower()).strip("_")
    if not slug or not site_scope:
        raise SystemExit("Selected site and consent must produce valid schema names.")
    schema = f"{prefix}_{site_scope}_{slug}_{suffix}"
    access_schema = f"{prefix}_{site_scope}_{slug}_{access_suffix}"
    vars_json = json.dumps(
        {
            "unioned_srcs": list(sources),
            "site_filters": run_sites,
            "consent_filters": [consent],
            "pipeline_schema": schema,
            "access_schema": access_schema,
        },
        separators=(",", ":"),
    )
    print(
        f"{consent}\t{','.join(site.removeprefix('cmg_') for site in run_sites)}"
        f"\t{len(selected_names)}"
        f"\t{schema}\t{access_schema}\t{vars_json}"
    )
PY
)"

if [[ -z "$groups" ]]; then
  echo "No consent groups selected." >&2
  exit 1
fi

cd "$PROJECT_DIR"
mapfile -t group_lines <<< "$groups"
total="${#group_lines[@]}"
index=0

for group_line in "${group_lines[@]}"; do
  IFS=$'\t' read -r consent site_scope source_count schema access_schema vars_json <<< "$group_line"
  index=$((index + 1))

  if [[ "$MODE" == "list" ]]; then
    printf '%-45s %-16s %2s snapshot(s)  %s  %s\n' \
      "$consent" "$site_scope" "$source_count" "$schema" "$access_schema"
    continue
  fi

  command=("$DBT_BIN" build --profiles-dir "$PROFILES_DIR")
  [[ -n "$PROFILE" ]] && command+=(--profile "$PROFILE")
  [[ -n "$TARGET" ]] && command+=(--target "$TARGET")
  [[ -n "$THREADS" ]] && command+=(--threads "$THREADS")
  command+=(--select +tag:stb tag:access --vars "$vars_json")
  "$NO_FAIL_FAST" && command+=(--no-fail-fast)
  "$FULL_REFRESH" && command+=(--full-refresh)

  if [[ "$MODE" == "dry-run" ]]; then
    printf '[%s/%s] sites=%s consent=%s schema=%s access_schema=%s sources=%s\n' \
      "$index" "$total" "$site_scope" "$consent" "$schema" "$access_schema" "$source_count"
    printf '  vars=%s\n' "$vars_json"
    printf '  command:'
    printf ' %q' "${command[@]}"
    printf '\n'
  else
    printf '[%s/%s] sites=%s consent=%s schema=%s access_schema=%s sources=%s\n' \
      "$index" "$total" "$site_scope" "$consent" "$schema" "$access_schema" "$source_count"
    "${command[@]}"
  fi

  count_args="$(
    python - "$schema" "$access_schema" "${COUNT_SCHEMAS[@]}" <<'PY'
import json
import sys

schema, access_schema, *extra_schemas = sys.argv[1:]
print(json.dumps({
    "schemas": list(dict.fromkeys([schema, access_schema, *extra_schemas])),
    "output_schema": schema,
}, separators=(",", ":")))
PY
  )"
  count_command=("$DBT_BIN" run-operation count_schema_tables --profiles-dir "$PROFILES_DIR")
  [[ -n "$PROFILE" ]] && count_command+=(--profile "$PROFILE")
  [[ -n "$TARGET" ]] && count_command+=(--target "$TARGET")
  [[ -n "$THREADS" ]] && count_command+=(--threads "$THREADS")
  count_command+=(--vars "$vars_json" --args "$count_args")

  if [[ "$MODE" == "dry-run" ]]; then
    printf 'Table-count results: %s.schema_table_counts\n' "$schema"
    printf '  count args=%s\n' "$count_args"
    printf '  command:'
    printf ' %q' "${count_command[@]}"
    printf '\n'
  else
    printf 'Saving table counts to %s.schema_table_counts\n' "$schema"
    "${count_command[@]}"
  fi
done
