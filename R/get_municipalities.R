#' Get Communities
#'
#' @return
#' @export
#'
#' @examples
#' coms <- get_municipalities()
#' View(coms)
get_municipalities <- function(){
  # API
  url <- "https://www.zefix.admin.ch/ZefixREST/api/v1/community"

  # Request
  response <- httr::GET(url)

  if(httr::status_code(response) == 200){
    # Convert into json
    data <- jsonlite::fromJSON(
              httr::content(response, type = "text", encoding = "UTF-8")) %>%
              as_tibble() %>%
              mutate(file = paste0("../zefix_data/",canton, "/", id,"_", gsub("\\/", "-",name)))

  } else {
    data <- NULL
  }

  # Return
  return(data)
}
