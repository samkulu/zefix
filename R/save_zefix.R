#' Save Zefix Data into ./data folder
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
  usethis::use_data(zefix, overwrite = TRUE)
}
