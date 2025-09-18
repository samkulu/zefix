#' Write Data Set aggregated into Cache
#'
#' @param result
#'
#' @return
#' @export
#'
#' @examples
#' result <- read_cache()
#' write_ds(result)
write_ds <- function(result){
  saveRDS(result, "../zefix_data/zefix.rds")
}
