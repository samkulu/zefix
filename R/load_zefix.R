#' Load Zefix data from Package
#'
#' @return
#' @export
#'
#' @examples
#' load_zefix()
load_zefix <- function(method = "pkg"){

  if(method == "pkg"){

    # Load from external data of package
    zefix <<- readRDS(system.file("extdata", "zefix.rds", package = "zefix"))

    # Load from ./data/zefix.rda folder of package
    # data("zefix", package = "zefix", envir = globalenv())

  } else {

    # Cache
    stopifnot(file.exists("../zefix_data/zefix.rds"))
    zefix <<- readRDS("../zefix_data/zefix.rds")

  }

}
