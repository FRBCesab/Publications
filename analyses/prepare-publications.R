##
##
##

# Import Dafnee database ----
dafnee <- readxl::read_xlsx(here::here("data", "fairness-journals.xlsx"))
dafnee <- dafnee[, -2]

# Import publications from Zotero ----
refs <- zotapi::zapi_get_items(
  scope = "group",
  library_id = "4784005"
)

# Keep only 'journalArticle' ----
refs <- refs[refs[["item_type"]] == "journalArticle", ]

# Remove '_Core' collection ----
refs <- refs[!(refs[["collection_name"]] %in% c("_Core", "Desybel")), ]

# Remove duplicated item ----
refs <- refs[!duplicated(refs[["item_key"]]), ]

# Merge datasets ----
refs <- merge(
  refs,
  dafnee,
  by.x = "publication_name",
  by.y = "zotero_publication_name",
  all = FALSE
)


# Normalize authors ----
# authors <- format_authors(refs[["author"]])

x <- tapply(
  refs[["item_key"]],
  list(refs[["date"]], refs[["academic_friendly"]]),
  length
) |>
  as.data.frame()

apply(x, 1, function(i) i["yes"] / sum(i)) |>
  barplot(ylim = c(0, 1))
