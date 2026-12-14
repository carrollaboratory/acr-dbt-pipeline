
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


bucket <- Sys.getenv("WORKSPACE_BUCKET")
if (bucket == "") {
  bucket <- "bucket_placeholder"
}

execute <- function(query, max_rows = 50, max_width = 40, format = "rst") {
  result <- dbGetQuery(con, query)
  total_rows <- nrow(result)
  if (total_rows == 0) {
    message("Query executed successfully, but returned 0 rows.")
    return(invisible(result))
  }
  preview <- head(result, max_rows)
  for (col_name in names(preview)) {
    txt <- as.character(preview[[col_name]])
    too_long <- !is.na(txt) & nchar(txt) > max_width
    txt[too_long] <- paste0(substr(txt[too_long], 1, max_width - 3), "...")
    preview[[col_name]] <- txt
  }
  summary_line <- sprintf("\nShowing %d of %d available rows.", nrow(preview), total_rows)
  output <- c(as.character(kable(preview, format = format)), summary_line)
  if (interactive() && isatty(stdout()) && nzchar(Sys.which("less"))) {
    p <- pipe("less -S", "w")
    writeLines(output, p)
    close(p)
  } else {
    cat(output, sep = "\n")
  }
  invisible(result)
}


# Print a result as a Markdown table. In Google Docs paste with
# Edit > Paste from Markdown (enable it in Tools > Preferences first).
print_table <- function(df) {
  cells <- as.data.frame(lapply(df, function(x) gsub("|", "\\|", as.character(x), fixed = TRUE)))
  cells[is.na(cells)] <- "NULL"
  row_line <- function(x) paste0("| ", paste(x, collapse = " | "), " |")
  cat(row_line(names(df)), row_line(rep("---", ncol(df))),
      apply(cells, 1, row_line), sep = "\n")
  invisible(df)
}

# Write a result to CSV (default ~/pipelines/data/analysis/r_query_result.csv)
# and print the path. Rename with file= and/or dir=.
save_csv <- function(df, file = "r_query_result.csv", dir = "~/pipelines/data/analysis") {
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  path <- file.path(path.expand(dir), file)
  write.csv(df, path, row.names = FALSE, na = "")
  message("Wrote ", nrow(df), " rows to ", path)
  invisible(path)
}

# Usage:
#   r <- execute("select ...")
#   print_table(r)                                  # copy into a Google Doc
#   save_csv(r)                                     # default file
#   save_csv(r, "yale_gru_files.csv", dir = "~/pipelines/data/analysis/cmg")
