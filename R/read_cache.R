#' Read Cached RDS Files
#'
#' @return
#' @export
#'
#' @examples
#' zefix <- read_cache()
#' save_zefix(zefix)
read_cache <- function(){
  # Get files all inclusive aggregated rds-file
  fls <- list.files("../zefix_data/", recursive = TRUE, full.names = TRUE)

  # Exclude rds files (aggregated rds file)
  fls <- fls[!grepl("\\.rd[as]$", fls)]

  coms <<- get_municipalities()

  # RDS files are gzip compressed
  # Therefore the 2115 files have only 41.3 MB on a file system
  # reading und unzipping means that we get an object of 517.9 MB size


  tmp <- lapply(fls, readRDS)
  names(tmp) <- fls

  result <- do.call(rbind,tmp) %>%
            mutate(
              fullname = rownames(.),
              file =  basename(fullname),
              id = gsub("([0-9]+)_.*", "\\1", file) %>% as.integer()
            ) %>%
            select(-file, -fullname) %>%
            left_join(coms %>% rename(municipality = name), by = "id")

  # Return
  return(result)
}
