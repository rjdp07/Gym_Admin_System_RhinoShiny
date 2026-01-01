box::use(
  shiny[bootstrapPage, div, moduleServer, NS],
)

box::use(
  app/view/login,
  
)

#' @export
ui <- function(id) {
  ns <- NS(id)
  bootstrapPage(
   login$ui(ns("login"))
  )
}

#' @export
server <- function(id) {
  moduleServer(id, function(input, output, session) {
    login$server("login")
  })
}
