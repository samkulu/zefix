run_zefix <- function(){
  # Handelregister Statistiken, BJ
  # https://www.bj.admin.ch/bj/de/home/wirtschaft/handelsregister/statistik.html

  # Get Communities
  coms <- get_municipalities()

  # Download all canton data
  download_canton("ZH")
  download_canton("GE")
  download_canton("TI")
  download_canton("AI")
  download_canton("AR")
  download_canton("AG")
  download_canton("VS")
  download_canton("BL")
  download_canton("BS")
  download_canton("BE")
  download_canton("FR")
  download_canton("GL")
  download_canton("GR")
  download_canton("JU")
  download_canton("LU")
  download_canton("NE")
  download_canton("NW")
  download_canton("OW")
  download_canton("SH")
  download_canton("SZ")
  download_canton("SO")
  download_canton("SG")
  download_canton("TG")
  download_canton("UR")
  download_canton("VD")
  download_canton("ZG")


  # Read Cached data
  zefix <- read_cache()
  write_ds(result)
  # zefix <<- read_ds()


  # Build
  # library(zefix)
  # zefix
  # load_zefix()

}
