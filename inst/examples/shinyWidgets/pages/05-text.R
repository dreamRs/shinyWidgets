
# Text inputs -------------------------------------------------------------


gallery_page(
  id = "textInputIcon",
  title = "textInputIcon",
  category = "Text",
  icon = "font",
  description = "A text input with icons or text before and/or after it, and any input type (password, email...).",
  functions = c("textInputIcon()", "updateTextInputIcon()"),
  doc = "textInputIcon",

  gallery_example(
    title = "Icons",
    ui = function() {
      tagList(
        textInputIcon(
          inputId = "texticon_user",
          label = "Username:",
          icon = icon("user")
        ),
        textInputIcon(
          inputId = "texticon_url",
          label = "Website:",
          placeholder = "my-site",
          icon = list("https://", ".com")
        )
      )
    },
    value = c("texticon_user", "texticon_url")
  ),

  gallery_example(
    title = "Password, large size",
    ui = function() {
      textInputIcon(
        inputId = "texticon_password",
        label = "Password:",
        icon = icon("lock"),
        inputType = "password",
        size = "lg"
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        textInputIcon(
          inputId = "texticon_update",
          label = "Contact:",
          placeholder = "Email address",
          icon = icon("envelope")
        ),
        actionButton(inputId = "texticon_update_phone", label = "Use phone"),
        actionButton(inputId = "texticon_update_email", label = "Use email")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$texticon_update_phone, {
        updateTextInputIcon(
          inputId = "texticon_update",
          value = "",
          placeholder = "Phone number",
          icon = icon("phone")
        )
      })
      observeEvent(input$texticon_update_email, {
        updateTextInputIcon(
          inputId = "texticon_update",
          value = "",
          placeholder = "Email address",
          icon = icon("envelope")
        )
      })
    }
  )
)




gallery_page(
  id = "searchInput",
  title = "searchInput",
  category = "Text",
  icon = "magnifying-glass",
  description = "A text input whose value is sent to the server only when the user presses Enter or clicks the search button.",
  functions = c("searchInput()", "updateSearchInput()"),
  doc = "searchInput",

  gallery_example(
    title = "With search and reset buttons",
    ui = function() {
      searchInput(
        inputId = "search_default",
        label = "Search:",
        placeholder = "Type something, then press Enter",
        btnSearch = icon("magnifying-glass"),
        btnReset = icon("xmark"),
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    description = "With trigger = TRUE, the new value is sent to the server immediately.",
    ui = function() {
      tagList(
        searchInput(
          inputId = "search_update",
          label = "Search:",
          btnSearch = icon("magnifying-glass"),
          width = "100%"
        ),
        actionButton(inputId = "search_update_btn", label = "Search 'shiny'")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$search_update_btn, {
        updateSearchInput(
          session = session,
          inputId = "search_update",
          value = "shiny",
          trigger = TRUE
        )
      })
    }
  )
)
