box::use(
  bslib[nav_panel, navset_pill, page_fluid],
  shiny[moduleServer, NS],
)

box::use(
  app/view/favorites,
  app/view/hello,
  app/view/hist,
  app/view/mapfilter,
)

box::use(
  app/logic/const,
)

#' @export
ui <- function(id) {
  ns <- NS(id)
  page_fluid(
    navset_pill(
      nav_panel("Histogram", hist$ui(ns("mod1"))), 
      nav_panel("Hello",  hello$ui(ns("helloname"))), 
      nav_panel("Favorites", 
                favorites$ui(ns("fruits"), category = "fruits", choices = const$fruits),
                favorites$ui(ns("vege"), category = "vegetables", choices = const$vegetables)),
      nav_panel("Map Filter", mapfilter$ui(ns("mapf")))
    ), 
    id = ns("tab"))
}



#' @export
server <- function(id) {
  moduleServer(id, function(input, output, session) {
    hist$server("mod1")
    hello$server("helloname")
    favorites$server("fruits")
    favorites$server("vege")
    mapdata <- readRDS("app/data/mapdata.rds")
    mapfilter$server("mapf", mapdata = mapdata)
  })
}
