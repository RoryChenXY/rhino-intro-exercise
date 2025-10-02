box::use(
  shiny,
)

box::use(
  app/logic/reverse[reverse_words]
)

#" @export
ui <- function(id) {
  ns <- shiny$NS(id)
  shiny$div(
    shiny$h1("Hello, World!"),
    shiny$textInput(inputId = ns("yname"), 
                    label = "Your Name",
                    value = "",
                    placeholder = NULL),
    shiny$textOutput(outputId = ns("greeting")),
    shiny$textOutput(outputId = ns("revname"))
  )
}

#" @export
server <- function(id) {
  shiny$moduleServer(id, function(input, output, session) {
    output$greeting <- shiny::renderText({
      paste("Hello, ", input$yname, "!", sep = "")
    })
    output$revname <- shiny::renderText({
      reverse_words(input$yname)
    })
  })
}