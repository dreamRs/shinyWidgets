
# Buttons -----------------------------------------------------------------


gallery_page(
  id = "actionBttn",
  title = "actionBttn & downloadBttn",
  category = "Buttons",
  icon = "hand-pointer",
  description = "Action and download buttons with many styles, colors and sizes.",
  functions = c("actionBttn()", "downloadBttn()"),
  doc = "actionBttn",
  library = list(name = "bttn.css", url = "https://bttn.surge.sh/", type = "css"),

  gallery_example(
    title = "Styles",
    wide = TRUE,
    value = FALSE,
    ui = function() {
      styles <- c(
        "simple", "bordered", "minimal", "stretch", "jelly", "gradient",
        "fill", "material-flat", "pill", "float", "unite"
      )
      tags$div(
        class = "d-flex flex-wrap gap-2",
        lapply(styles, function(style) {
          actionBttn(
            inputId = paste0("bttn_style_", style),
            label = style,
            style = style,
            color = "primary"
          )
        })
      )
    }
  ),

  gallery_example(
    title = "Colors",
    wide = TRUE,
    value = FALSE,
    ui = function() {
      colors <- c("default", "primary", "warning", "danger", "success", "royal")
      tags$div(
        class = "d-flex flex-wrap gap-2",
        lapply(colors, function(color) {
          actionBttn(
            inputId = paste0("bttn_color_", color),
            label = color,
            style = "jelly",
            color = color
          )
        })
      )
    }
  ),

  gallery_example(
    title = "Sizes, icons and block",
    ui = function() {
      tagList(
        actionBttn(inputId = "bttn_xs", label = "Extra small", size = "xs", style = "fill", color = "success"),
        actionBttn(inputId = "bttn_md", label = "Medium", icon = icon("rocket"), style = "fill", color = "success"),
        actionBttn(inputId = "bttn_circle", icon = icon("bars"), style = "material-circle", color = "danger"),
        tags$br(), tags$br(),
        actionBttn(inputId = "bttn_block", label = "Full width", style = "stretch", color = "primary", block = TRUE)
      )
    }
  ),

  gallery_example(
    title = "Counting clicks",
    description = "As with actionButton(), the value is the number of clicks.",
    ui = function() {
      actionBttn(
        inputId = "bttn_click",
        label = "Click me!",
        icon = icon("hand-pointer"),
        style = "unite",
        color = "royal"
      )
    }
  ),

  gallery_example(
    title = "Download button",
    ui = function() {
      downloadBttn(
        outputId = "bttn_download",
        label = "Download iris as CSV",
        style = "bordered",
        color = "primary"
      )
    },
    value = FALSE,
    server = function(input, output, session) {
      output$bttn_download <- downloadHandler(
        filename = "iris.csv",
        content = function(file) {
          write.csv(iris, file, row.names = FALSE)
        }
      )
    }
  )
)




gallery_page(
  id = "otherButtons",
  title = "Circle & grouped buttons",
  category = "Buttons",
  icon = "circle",
  description = "Round buttons for icons, and groups of action buttons.",
  functions = c("circleButton()", "actionGroupButtons()"),
  doc = "circleButton",

  gallery_example(
    title = "Circle buttons",
    ui = function() {
      tagList(
        circleButton(inputId = "circle_default", icon = icon("gear")),
        circleButton(inputId = "circle_primary", icon = icon("plus"), status = "primary"),
        circleButton(inputId = "circle_success", icon = icon("check"), status = "success", size = "sm"),
        circleButton(inputId = "circle_danger", icon = icon("trash"), status = "danger", size = "lg")
      )
    }
  ),

  gallery_example(
    title = "Group of action buttons",
    description = "Each button has its own inputId.",
    ui = function() {
      actionGroupButtons(
        inputIds = c("group_btn_back", "group_btn_play", "group_btn_next"),
        labels = list(icon("backward"), icon("play"), icon("forward")),
        status = "primary"
      )
    },
    value = c("group_btn_back", "group_btn_play", "group_btn_next")
  )
)
