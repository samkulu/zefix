#' Save Zefix Data
#'
#' @param zefix
#'
#' @return
#' @export
#'
#' @examples
#' zefix <- read_cache()
#' save_zefix(zefix)
save_zefix <- function(zefix){

  # Write Project's external data
  if(list.files(pattern = "\\.Rproj$") == "zefix.Rproj")
    saveRDS(zefix, file = "inst/extdata/zefix.rds") # compress = "xz" (7zip)

  # Write aggrate to Cache directory
  if(dir.exists("../zefix_data"))
    saveRDS(zefix, "../zefix_data/zefix.rds")

  # Write into ./data/zefix.rda folder
  # Don't it's too slow for devtools::load_all(".") // Shortcut Shift-Ctrl-L

  # usethis::use_data(zefix, overwrite = TRUE)
}
