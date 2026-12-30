# =============================================================================
# Nädalavahetuse uuendus: ainult avalehe elektri börsihind.
#
# Käivitamine repo juurkaustast:   Rscript R/uuenda_elekter.R
#
# Muudab failis docs/data/naitajad.json ainult välja elekter_paev (Eesti päevahinnad).
# Kõik muud andmed, ka elektri kuu keskmised, uuendab tööpäeviti R/uuenda.R.
# Faili seis.json siin ei kirjutata: siis näitab leht "andmed seisuga" kuupäevana viimast
# täisuuendust, mitte päeva, mil kontrolliti ainult elektrihinda.
# Vea korral jääb eelmine fail alles ja hoiatus läheb faili hoiatused.txt.
# =============================================================================

options(warn = 1, timeout = 300)
Sys.setenv(TZ = "Europe/Tallinn")
invisible(suppressWarnings(Sys.setlocale("LC_CTYPE", "C.UTF-8")))
if (!file.exists("R/uuenda_elekter.R")) stop("Käivita skript repo juurkaustast: Rscript R/uuenda_elekter.R")

source("R/abi.R", encoding = "UTF-8")

message("== Elektri börsihind ==")
tryCatch(kirjuta_elekter_paev(elering_paevad()),
         error = function(e) hoiata("elekter_paev: ", conditionMessage(e), ". Jäetakse alles eelmine versioon."))

if (length(hoiatused)) {
  writeLines(hoiatused, "hoiatused.txt", useBytes = TRUE)
  message("\nValmis, ", length(hoiatused), " hoiatust (vt hoiatused.txt).")
} else {
  if (file.exists("hoiatused.txt")) file.remove("hoiatused.txt")
  message("\nValmis, hoiatusi pole.")
}
