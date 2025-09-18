#' Load Zefix data from Package and show it
#'
#' @return
#' @export
#'
#' @examples
#' load_zefix()
load_zefix <- function(){
  data("zefix", package = "zefix", envir = globalenv())
  # View(zefix)
}
