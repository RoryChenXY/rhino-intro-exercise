box::use(
  shiny[bootstrapPage, div, moduleServer, NS, renderUI, tags, uiOutput],
  bslib[page_fluid, navset_pill, nav_panel]
)

box::use(
  app/view/hist,
  app/view/hello,
  app/view/favorites,
  app/view/mapfilter
)

box::use(
  app/logic/const
)

mapdata <- readRDS("app/data/mapdata.rds")



#' @export
ui <- function(id) {
  ns <- NS(id)
  
  page_fluid(
    navset_pill( 
      nav_panel("Histogram", hist$ui(ns("mod1"))), 
      nav_panel("Hello",  hello$ui(ns("helloname"))), 
      nav_panel("Favorites", favorites$ui(ns("fruits"), category = "fruits", choices = const$fruits),
                favorites$ui(ns("vege"), category = "vegetables", choices = const$vegetables)),
      nav_panel("Map Filter", mapfilter$ui(ns("mapf")))
    
    ), 
    id = ns("tab")
  )

}



#' @export
server <- function(id) {
  shiny::moduleServer(id, function(input, output, session) {
    
    hist$server("mod1")
    hello$server("helloname")
    
    favorites$server("fruits")
    favorites$server("vege")
    
    mapfilter$server("mapf", mapdata = mapdata)
  })
}
