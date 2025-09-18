#' Read Dataset from aggregated Cache
#'
#' @return
#' @export
#'
#' @examples
read_ds <- function(){
  stopifnot(file.exists("../zefix_data/zefix.rds"))
  zefix <<- readRDS("../zefix_data/zefix.rds")
}
