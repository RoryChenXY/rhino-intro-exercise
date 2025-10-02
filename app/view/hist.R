box::use(
  datasets[faithful],
  graphics[hist],
  shiny,
)

#' @export
ui <- function(id) {
  ns <- shiny$NS(id)
  
  shiny$fluidPage(
    shiny$titlePanel("Hello, Shiny!"),
    shiny$sidebarLayout(
      shiny$sidebarPanel(
        shiny$sliderInput(
          inputId = ns("bin"),
          label = "Number of bins:",
          min = 1,
          max = 50,
          value = 30
        )
      ),
      shiny$mainPanel(
        shiny$plotOutput(outputId = ns("distPlot"))
      ))
  )
}

#' @export
server <- function(id) {
  shiny$moduleServer(id, function(input, output, session) {

    
    output$distPlot <- shiny::renderPlot({
      
      x    <- faithful$waiting
      bins <- seq(min(x), max(x), length.out = input$bin + 1)    
      hist(x, breaks = bins, col = "#007bc2", border = "white",
           xlab = "Waiting time to next eruption (in mins)",
           main = "Histogram of waiting times")
    })
  })
}
