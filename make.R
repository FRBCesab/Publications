#' publications: A Research Compendium
#'
#' @description
#' A paragraph providing a full description of the project and describing each 
#' step of the workflow.
#'
#' @author Nicolas Casajus \email{nicolas.casajus@fondationbiodiversite.fr}
#'
#' @date 2026/12/17


# SETUP PROJECT ----

## Install external dependencies (listed in DESCRIPTION) ----
pak::local_install_deps()

## Load project addins (R functions and required packages) ----
devtools::load_all()


# RUN PROJECT ----

# List all R scripts in a sequential order and using the following form:
# source(here::here("analyses", "script_X.R"))
