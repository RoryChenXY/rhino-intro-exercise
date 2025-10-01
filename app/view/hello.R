# app/view/hello.R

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
    
    ## update the inputID with ns()
    shiny$textInput(inputId = ns("yname"), 
                    label = "Your Name",
                    value = "",
                    placeholder = NULL),
    
    
    ## update the outputId with ns()
    shiny$textOutput(outputId = ns("greeting")),
    
    ## Add new output with reversed name
    shiny$textOutput(outputId = ns("revname"))
    
  )
}

#" @export
server <- function(id) {
  shiny$moduleServer(id, function(input, output, session) {
    # update inputID & # outputId
    
    output$greeting <- shiny::renderText({
      paste("Hello, ", input$yname, "!", sep = "")
    })
    
    
    output$revname <- shiny::renderText({
      reverse_words(input$yname)
    })
  })
}