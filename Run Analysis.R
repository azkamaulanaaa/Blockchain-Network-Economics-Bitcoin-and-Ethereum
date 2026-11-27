# Run from the repository root: Rscript "Run Analysis.R"
stopifnot(getRversion() >= "4.2.0", file.exists("Data/Source Register.csv"))
for (folder in c("Data/Processed", "Results/Tables", "Results/Figures")) dir.create(folder, recursive = TRUE, showWarnings = FALSE)

# ---- 1. Shared Functions ----
# Shared analysis functions (base R only)
read_data <- function(path) read.csv(path, check.names = FALSE, stringsAsFactors = FALSE, na.strings = c("", "NA"), fileEncoding = "UTF-8")
write_data <- function(x, path) { dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE); write.csv(x, path, row.names = FALSE, na = "NA", fileEncoding = "UTF-8") }
assert_columns <- function(d, cols) stopifnot(all(cols %in% names(d)))

# ---- 2. 01 Validate Sources ----
# Verify local raw data and source keys. No network requests.
sources <- read_data("Data/Source Register.csv")
assert_columns(sources, c("Source ID", "URL"))
stopifnot(!anyDuplicated(sources[["Source ID"]]), all(nzchar(sources[["Source ID"]])), all(grepl("^https?://", sources$URL)))
files <- list.files("Data/Raw", pattern = "[.]csv$", full.names = TRUE)
checks <- lapply(files, function(p) {
  d <- read_data(p); stopifnot(nrow(d) > 0, !anyDuplicated(d))
  if ("source id" %in% names(d)) stopifnot(all(!is.na(d[["source id"]]) & d[["source id"]] %in% sources[["Source ID"]]))
  data.frame(file = basename(p), rows = nrow(d), columns = ncol(d), missing_cells = sum(is.na(d)), md5 = unname(tools::md5sum(p)))
})
write_data(do.call(rbind, checks), "Results/Tables/Data Audit.csv")

# ---- 3. 02 Data Cleaning ----
# Preserve the original extracts. No imputation or fabricated observations.
files <- list.files("Data/Raw", pattern = "[.]csv$", full.names = TRUE)
for (p in files) {
  d <- read_data(p)
  if ("month" %in% names(d)) { stopifnot(!anyNA(as.Date(paste0(d$month,"-01")))); d <- d[order(d$month),,drop=FALSE] }
  write_data(d, file.path("Data/Processed",basename(p)))
}

# ---- 4. 03 Main Analysis ----
d <- read.csv("Data/Processed/Block Evidence.csv",check.names=FALSE,na.strings=c("","NA"))
b <- d[d$network=="BTC",]; stopifnot(nrow(b)==1,b[["transactions"]]>0)
out <- data.frame(block=b[["block height"]],fee_share_percent=100*b[["fee total native"]]/(b[["fee total native"]]+b[["subsidy native"]]),fee_per_reported_transaction=b[["fee total native"]]/b[["transactions"]]); write.csv(out,"Results/Tables/Block Metrics.csv",row.names=FALSE)

png("Results/Figures/Bitcoin Block Reward Composition.png",width=1400,height=800,res=140)
barplot(c(b[["fee total native"]],b[["subsidy native"]]),names.arg=c("Transaction fees","Block subsidy"),ylab="BTC",main="Bitcoin block 840000: selected observation",col=c("#126782","#BBBBBB")); dev.off()

# ---- 5. 04 Robustness Checks ----
d <- read_data("Data/Processed/Block Evidence.csv"); b <- d[d$network=="BTC", ]
# Alternative denominator is illustrative, conditional on exactly one coinbase entry.
write_data(data.frame(denominator=c("Explorer count", "Explorer count minus one"), fee_per_transaction_btc=b[["fee total native"]]/c(b$transactions,b$transactions-1)), "Results/Tables/Denominator Sensitivity.csv")

writeLines(capture.output(sessionInfo()), "Results/R Session Information.txt")
message("Analysis completed successfully.")
