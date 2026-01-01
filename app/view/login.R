box::use(
  shiny[moduleServer, NS, reactive,fluidPage],
  htmltools[div],
  shinyauthr[loginUI,logoutUI,loginServer,logoutServer]
)

box::use(
  app/logic/data[fetch_user_credentials],
)

#' @export
ui <- function(id) {
  ns <- NS(id)
  fluidPage(
    div(class = "pull-right",logoutUI(id = ns("logout") )),
    loginUI(id = ns("login"))
  )

  
}

#' @export
server <- function(id) {
  moduleServer(id, function(input,output,session){
    
    credentials <- loginServer(
      id = "login",
      data = fetch_user_credentials(),
      user_col = user,
      pwd_col = password,
      sodium_hashed = TRUE,
      log_out = reactive(logout_init())
    )
    
    # Logout to hide
    logout_init <- logoutServer(
      id = "logout",
      active = reactive(credentials()$user_auth)
    )

    
    
  })
}