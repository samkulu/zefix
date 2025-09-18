#' Read Cached RDS Files
#'
#' @return
#' @export
#'
#' @examples
#' result <- read_cache()
#' write_ds(result)
read_cache <- function(){
  # Get files all inclusive aggregated rds-file
  fls <- list.files("../zefix_data/", recursive = TRUE, full.names = TRUE)

  # Exclude rds files (aggregated rds file)
  fls <- fls[!grepl("\\.rds$", fls)]

  coms <<- get_municipalities()

  # RDS files are gzip compressed
  # Therefore the 2115 files have only 41.3 MB on a file system
  # reading und unzipping means that we get an object of 517.9 MB size
  #
  # This does not show the source file or municipality_id
  # zefix_data <- lapply(fls, readRDS)
  # names(zefix_data) <- fls
  # data <- bind_rows(zefix_data)


  data <- bind_rows(lapply(fls, function(f) {
              readRDS(f) %>% mutate(file = basename(f))
            })) %>%
            mutate(id = as.integer(strsplit(file, split="_")[[1]][1])) %>%
            select(-file)

  result <- data %>%
          left_join(coms %>% rename(municipality = name), by = "id")


  return(result)
}
