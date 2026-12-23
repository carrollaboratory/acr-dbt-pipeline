# ============================================================================
# Tool to query tables in the duckdb database.

# Helpers Usage:
#   r <- execute("select ...")
#   print_table(r)                                  # copy into a Google Doc
#   save_csv(r)                                     # default file
#   save_csv(r, "yale_gru_files.csv", dir = "~/pipelines/data/analysis/cmg")
# ============================================================================

source("~/pipelines/acr-dbt-pipeline/scripts/rstudio/query_helpers.R")

drv <- duckdb(dbdir = "~/pipelines/data/gregor_r05/harmonized/gregor_r05_gru_hmb_2026.duckdb")
con <- dbConnect(drv)
# dbDisconnect(con)
# View(r)

# ============================================================================
# Analysis 
# ============================================================================
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
r <- execute("
SELECT distinct concept_id::integer
from gr05_gru_hmb_dev.gr05_int_concepts
-- WHERE TRY_CAST(concept_id AS INTEGER) IS NULL
-- and concept_id is not null
-- AND TRY_CAST(concept_id AS BIGINT) IS NOT NULL;
")
View(r)
# --------------------------------------------------
r <- execute("
  SELECT count(concept_concept_curie)
  FROM gr05_gru_hmb_dev.gr05_stb_subjectassertion_concept
  --left join gr05_gru_hmb_dev.gr05_stb_concept
  --on concept_curie = concept_concept_curie
  --where concept_curie is null

")
View(r)
save_csv(r, "sa_concept_concept_curie_not_in_vocab_concept" , dir = "~/pipelines/data/gregor_r05/analysis")
# --------------------------------------------------
# --------------------------------------------------

# --------------------------------------------------
r <- execute("
  SELECT * exclude(access_policy_gid, relation_concept_curie,  relation_vocabulary_prefix, study_gid)
  FROM gr05_gru_hmb_dev.gr05_int_family_relationships
  where subject_gid_1 like 'sb-9%'
")
View(r)
# --------------------------------------------------
r <- execute("
  SELECT *
  FROM gr05_gru_hmb_dev.gr05_main_subject
  where internal_project_id is not null

limit 10
")
View(r)
# --------------------------------------------------
#Confirms subject didn't explode after joining annotations
r <- execute("
  SELECT 'main_subject' as tablename,
  count(*) as n                  
  FROM gr05_gru_hmb_dev.gr05_main_subject
union
  SELECT 'int_subject' as tablename,
  count(*) as n                  
  FROM gr05_gru_hmb_dev.gr05_int_subject
")

# --------------------------------------------------
# --------------------------------------------------

# --------------------------------------------------
# Take a look at the input to term-trawler before printing to csv
# Null prefix rows will error term-trawler(current version - there is a GH Issue in for this change)
r <- execute("
  SELECT distinct *                                    
  FROM gr05_gru_hmb_dev.distinct_curie_prefix_list  s
  -- where prefix is null
")
save_csv(r, "pipeline_curie_list_for_term_trawler.csv", dir = "~/pipelines/data/gregor_r05/analysis")
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
r <- execute("
  SELECT distinct term_id                                       
  FROM gr05_gru_hmb_dev.gr05_main_phenotype  s
  where term_id not like 'HP:%'
")
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
r <- execute("
  SELECT distinct subject_id                                         
  FROM gr05_gru_hmb_dev.gr05_main_subject  s
")
# --------------------------------------------------
r <- execute("
  SELECT distinct phenotype_description,                                         
  FROM gr05_gru_hmb_dev.gr05_main_subject  s
")
# --------------------------------------------------
r <- execute("
  SELECT distinct phenotype_description,                                         
  FROM gr05_gru_hmb_dev.gr05_main_subject  s
")
# --------------------------------------------------
r <- execute("
  SELECT distinct ancestry_detail, reported_ethnicity, reported_race,sex,sex_detail                  
  FROM gr05_gru_hmb_dev.gr05_main_subject  s
")
# --------------------------------------------------
r <- execute("
  SELECT distinct affected_status,consent_code,  gregor_center , missing_variant_case, proband_relationship,proband_relationship_detail,recontactable,solve_status 
  -- phenotype_description,                                         
  FROM gr05_gru_hmb_dev.gr05_main_subject  s
")
# --------------------------------------------------
r <- execute("
select source_system, source_text,
       count(*) as n_rows,
       count(distinct mapped_code) as n_codes
from main_cmg.mapdragon_annotations_talon
group by all
having count(*) > 1
order by source_system, n_rows desc
")

r <- execute("
select source_system,
       count(*) as n_rows,
       count(distinct source_text) as n_text,
       count(distinct lower(trim(source_text))) as n_text_normalized
from main_cmg.mapdragon_annotations_talon
group by all
order by source_system
")



# ------------------------------------------

schema <- execute(
  "
SELECT 
    table_name,
    column_name,
    data_type,
    ordinal_position
FROM information_schema.columns
WHERE table_schema = 'cmg_yale_uwash_cam'
ORDER BY table_name, ordinal_position;
  "
)
save_csv(r, "cam_access_schema.csv", dir = "~/pipelines/data/cmg_yale_uwash")



table_metadata <- execute(
  "
SELECT 
    c.table_name,
    c.column_name,
    c.data_type
FROM information_schema.columns c
JOIN information_schema.tables t 
    ON c.table_schema = t.table_schema 
    AND c.table_name = t.table_name
WHERE c.table_schema = 'cmg_yale_uwash_cam'
  AND t.table_type = 'BASE TABLE'
ORDER BY c.table_name, c.ordinal_position;
  "
)
save_csv(table_metadata, "cam_access_columns.csv", dir = "~/pipelines/data/cmg_yale_uwash")


# ------------------------------------------

table_metadata <- execute(
  "SELECT table_name, COUNT(*) AS ncols
   FROM information_schema.columns
   WHERE table_schema = 'main_cmg'
   AND table_name like '%subject%'
   GROUP BY table_name"
)

shapes_list <- list()

for (t in table_metadata$table_name) {
  row_query <- sprintf(
    'SELECT COUNT(*) AS nrows FROM "%s"."%s"',
    "main_cmg",
    t
  )
  
  nrows <- execute(row_query)$nrows[1]
  
  ncols <- table_metadata$ncols[table_metadata$table_name == t]
  
  shapes_list[[length(shapes_list) + 1]] <- data.frame(
    table_name = t,
    nrows = nrows,
    ncols = ncols,
    stringsAsFactors = FALSE
  )
}

shapes <- do.call(rbind, shapes_list)
print(shapes)




# Which datasets have non-null columns ----------------------------------------

columns <- execute("
    SELECT column_name
    FROM information_schema.columns
    WHERE table_schema = 'main_cmg'
      AND table_name = 'cmg_main_subject'
    ORDER BY column_name
")$column_name

column_exprs <- paste(
  sprintf(
    'MAX(CASE WHEN "%s" IS NOT NULL THEN 1 ELSE 0 END) AS "%s"',
    columns, columns
  ),
  collapse = ",\n    "
)

query <- sprintf('
    SELECT
        ingest_provenance,
        %s
    FROM "main_cmg"."cmg_main_subject"
    GROUP BY ingest_provenance
    ORDER BY ingest_provenance
', column_exprs)

result <- execute(query)

# n unique values across all datasets ----------------------------------------

columns <- execute("
    SELECT column_name
    FROM information_schema.columns
    WHERE table_schema = 'main_cmg'
      AND table_name = 'cmg_main_subject'
    ORDER BY column_name
")$column_name

count_exprs <- paste(
  sprintf('COUNT(DISTINCT "%s") AS "%s"', columns, columns),
  collapse = ",\n    "
)

query <- sprintf('
    SELECT %s
    FROM "main_cmg"."cmg_main_subject"
', count_exprs)

result <- execute(query)


# n unique values group by dataset ----------------------------------------
# Don't run anvil_dataset. No ingest prov column. gr05_main_anvil_dataset
#gr05_main_family
#gr05_main_phenotype
#gr05_main_participant
#gr05_main_file_inventory


columns <- execute("
    SELECT column_name
    FROM information_schema.columns
    WHERE table_schema = 'gr05_gru_hmb_dev'
      AND table_name = 'gr05_main_file_inventory'
      AND column_name <> 'ingest_provenance'
    ORDER BY column_name
")$column_name

count_exprs <- paste(
  sprintf('COUNT(DISTINCT "%s") AS "%s"', columns, columns),
  collapse = ",\n    "
)

query <- sprintf('
    SELECT
        ingest_provenance,
        %s
    FROM "gr05_gru_hmb_dev"."gr05_main_file_inventory"
    GROUP BY ingest_provenance
    ORDER BY ingest_provenance
', count_exprs)

result <- execute(query)

write.csv(
  result,
  "~/pipelines/data/gregor_r05/analysis/gr05_main_file_inventory_unique_counts_groupby_ds.csv",      # filepath and tablename
  row.names = FALSE
)


# information schema ------------------------------------------

table_names <- execute(
  "SELECT * FROM information_schema.tables 
  where table_schema like 'gr05_gru_hmb_dev'
  "
)