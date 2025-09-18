#' Download Canton
#'
#' @param shortName
#'
#' @return
#' @export
#'
#' @examples
#' download_canton("ZH")
download_canton <- function(shortName = "ZH"){

  df <- coms %>% filter(canton == shortName)

  for(id in df$id){
    result <- get_companies(municipality_id = id)
  }

}
