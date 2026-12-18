format_authors <- function(x) {
  vapply(
    x,
    function(author_string) {
      # Handle missing values
      if (is.na(author_string)) {
        return(NA_character_)
      }

      # Normalize non-breaking spaces
      author_string <- stringr::str_replace_all(
        author_string,
        "[\\u00A0\\u202F]",
        " "
      )

      # Split authors
      authors <- stringr::str_split(author_string, ";\\s*")[[1]]

      formatted <- vapply(
        authors,
        function(author) {
          # Split first name and last name
          parts <- stringr::str_split_fixed(
            stringr::str_trim(author),
            ",\\s*",
            2
          )

          first_name <- parts[1]
          last_name <- parts[2]

          # Remove accents
          first_name <- stringi::stri_trans_general(first_name, "Latin-ASCII")
          last_name <- stringi::stri_trans_general(last_name, "Latin-ASCII")

          # Normalize capitalization
          last_name <- capitalize_lastname(last_name)

          # Remove periods
          first_name <- stringr::str_replace_all(first_name, "\\.", "")

          # Extract initials while preserving original hyphens
          initials <- stringr::str_replace_all(
            first_name,
            "([[:alpha:]])[[:alpha:]]+",
            "\\1"
          )

          # Remove remaining spaces
          initials <- stringr::str_replace_all(initials, "\\s+", "")

          # Combine last name and initials
          paste(
            stringr::str_trim(last_name),
            initials,
            sep = ", "
          )
        },
        character(1)
      )

      paste(formatted, collapse = "; ")
    },
    character(1),
    USE.NAMES = FALSE
  )
}


invert_authors <- function(x) {
  vapply(
    x,
    function(author_string) {
      # Handle missing values
      if (is.na(author_string)) {
        return(NA_character_)
      }

      # Split authors
      authors <- stringr::str_split(author_string, ";\\s*")[[1]]

      # Invert first name and last name
      inverted <- vapply(
        authors,
        function(author) {
          parts <- stringr::str_split_fixed(
            stringr::str_trim(author),
            ",\\s*",
            2
          )

          paste(parts[2], parts[1], sep = ", ")
        },
        character(1),
        USE.NAMES = FALSE
      )

      paste(inverted, collapse = "; ")
    },
    character(1),
    USE.NAMES = FALSE
  )
}


normalize_spaces <- function(x) {
  stringr::str_replace_all(
    x,
    "[\\u00A0\\u202F]",
    " "
  )
}


capitalize_lastname <- function(x) {
  vapply(
    x,
    function(name) {
      # Capitalize the first letter
      name <- stringr::str_to_upper(
        stringr::str_sub(name, 1, 1)
      ) |>
        paste0(stringr::str_sub(name, 2))

      # Capitalize letters after apostrophes
      name <- stringr::str_replace_all(
        name,
        "(['’])([[:alpha:]])",
        function(m) {
          paste0(
            stringr::str_sub(m, 1, 1),
            stringr::str_to_upper(stringr::str_sub(m, 2, 2))
          )
        }
      )

      name
    },
    character(1),
    USE.NAMES = FALSE
  )
}
