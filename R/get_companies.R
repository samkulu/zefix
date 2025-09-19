#' Get Companies in a Community
#'
#' @param municipality_id
#'
#' @return
#' @export
#'
#' @examples
#' municipality_id  = 248 # Zürich
#' df_zurich <- get_companies(municipality_id  = 248) # Zürich
#' df_zurich <- get_companies(municipality_id  = 248, force = TRUE) # Zürich
#' df_leuk   <- get_companies(municipality_id  = 2577) # Leuk
#' df_leukerbad <- get_companies(municipality_id  = 2578) # Leukerbad
#' df_zug <- get_companies(municipality_id  = 483) #Zug
get_companies <- function(municipality_id, verbose = FALSE, force = FALSE){
  if(!exists("coms")) coms <<- get_municipalities()

  filename <- coms %>% filter(id == municipality_id ) %>% pull(file)
  cat(filename)

  if(!dir.exists(dirname(filename))) dir.create(dirname(filename), recursive = TRUE)

  if(!force && file.exists(filename)){
    message(" exists")
    result <- readRDS(filename)
    return(result)
  }

  # Source
  url_firm_search <- "https://www.zefix.admin.ch/ZefixREST/api/v1/firm/search.json"


  # Initialize
  offset <- 0
  max_entries <- 999
  all_firms <- list()
  all_firms2 <- list()



  repeat {
    # Anfrage-Body
    body <- list(
      languageKey = "de",
      maxEntries = max_entries,
      offset = offset,
      legalSeats = list(municipality_id ),
      activeOnly = FALSE
    )

    # Anfrage senden
    response <- POST(
      url_firm_search,
      body = jsonlite::toJSON(body, auto_unbox = TRUE),
      encode = "json",
      httr::content_type_json()
    )

    # Antwort parsen
    result <- jsonlite::fromJSON(
              httr::content(response, as = "text", encoding = "UTF-8"))
    firms <- tibble(result$list)

    # Firmen zur Gesamtliste hinzufügen
    # all_firms2 <- append(all_firms, firms)

    all_firms[[length(all_firms) + 1]] <- firms

    # Wenn weniger als max_entries zurückkamen, sind wir am Ende
    if (nrow(firms) < max_entries) break

    # if(length(all_firms) > 150) browser()

    # Offset erhöhen
    offset <- offset + max_entries
    if(verbose) message(length(all_firms))
  }

  # In DataFrame umwandeln

  firmen_df <- do.call(rbind, lapply(all_firms, as.data.frame)) %>%
                as_tibble() %>% distinct()

  # Cache
  saveRDS(firmen_df, filename)
  message(" done")

  return(firmen_df)

}
