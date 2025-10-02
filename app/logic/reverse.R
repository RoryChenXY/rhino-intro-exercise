box::use(
  stringi[stri_reverse],
)

#' @export
reverse_words <- function(text) {
  stri_reverse(text)
}
