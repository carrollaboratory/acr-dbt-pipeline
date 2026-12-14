# ============================================================================
# Tool to query tables in the duckdb database.
# ============================================================================

if(!require("duckdb")) install.packages("duckdb")
if(!require("DBI")) install.packages("DBI")
if(!require("tidyverse")) install.packages("tidyverse")
if(!require("openxlsx")) install.packages("openxlsx")
if(!require("knitr")) install.packages("knitr")
library(duckdb)
library(DBI)
library(tidyverse)
library(openxlsx)
library(knitr)

drv <- duckdb(dbdir = "~/pipelines/data/cmg_yale_uwash/acr_dbt_pipeline.duckdb")
con <- dbConnect(drv)
# dbDisconnect(con)

source("~/acr-dbt-pipeline/scripts/rstudio/query_helpers.R")
# Helpers Usage:
#   r <- execute("select ...")
#   print_table(r)                                  # copy into a Google Doc
#   save_csv(r)                                     # default file
#   save_csv(r, "yale_gru_files.csv", dir = "~/pipelines/data/analysis/cmg")

# ============================================================================
# Analysis 
# ============================================================================
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
# --------------------------------------------------
r <- execute("
  SELECT *
  FROM main_cmg.cmg_int_source_concepts s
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

# information schema ------------------------------------------

table_names <- execute(
  "SELECT * FROM information_schema.tables 
  where table_schema like '%cmg_yale_uwash_cam'
  "
)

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

columns <- execute("
    SELECT column_name
    FROM information_schema.columns
    WHERE table_schema = 'main_cmg'
      AND table_name = 'cmg_main_workspace_attributes'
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
    FROM "main_cmg"."cmg_main_workspace_attributes"
    GROUP BY ingest_provenance
    ORDER BY ingest_provenance
', count_exprs)

result <- execute(query)

write.csv(
  result,
  "~/pipelines/data/analysis/cmg_main_workspace_attributes_unique_counts_groupby_ds.csv",
  row.names = FALSE
)