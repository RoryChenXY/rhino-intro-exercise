box::use(
  shiny,
)


# Define the images function
images <- function(filenames) {
  lapply(filenames, function(name) {
    shiny$img(
      src = paste0("/static/img/", name, ".jpg")
    )
  })
}

#' @export
ui <- function(id, category, choices) {
  ns <- shiny$NS(id)
  shiny$div(
    shiny$h1(paste("Favorite", category)),
    shiny$checkboxGroupInput(
      inputId = ns("item"),
      choices = choices,
      label = category,
      selected = NULL,
    ),
    shiny$uiOutput(
      ns("selimg")
    )
  )
}

#' @export
server <- function(id) {
  shiny$moduleServer(id, function(input, output, session) {
    output$selimg <- shiny::renderUI({
      images(input$item)
    })
  })
}
