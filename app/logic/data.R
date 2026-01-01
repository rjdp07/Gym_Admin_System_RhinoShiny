box::use(
  tibble[tibble],
  sodium[password_store],
)

fetch_user_credentials <- function(){
  user_base <- tibble(
    user = c("user1", "user2"),
    password = sapply(c("pass1", "pass2"),password_store),
    permissions = c("admin", "standard"),
    name = c("User One", "User Two")
  )
  return(user_base)
}