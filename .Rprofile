options(
  editor = function(name, file, title) {
    # Get the absolute file path
    file <- normalizePath(file, mustWork = FALSE)

    # 1. Positron: open the file in the integrated editor
    if (nzchar(Sys.getenv("POSITRON"))) {
      if (
        requireNamespace("rstudioapi", quietly = TRUE) &&
          rstudioapi::hasFun("navigateToFile")
      ) {
        rstudioapi::navigateToFile(file)
      } else {
        stop("navigateToFile API is not available in Positron.")
      }

      # 2. Zed: open the file in the existing project window
    } else if (identical(Sys.getenv("ZED_TERM"), "true")) {
      system2(
        path.expand("~/.local/bin/zed"),
        args = c("--add", shQuote(file)),
        wait = FALSE
      )

      # 3. Terminal: open the file with Nano
    } else {
      editor <- Sys.which("nano")

      if (!nzchar(editor)) {
        stop("Nano is not installed.")
      }

      system2(editor, shQuote(file), wait = TRUE)
    }
  }
)
