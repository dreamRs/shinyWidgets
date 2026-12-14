#### Regular Examples ----

library(shiny)
library(shinyWidgets)

ui <- fluidPage(
  h1("Autonumeric Inputs"),
  br(),
  autonumericInput(
    inputId = "id1",
    label = "Default Input",
    value = 1234.56
  ),
  verbatimTextOutput("res1"),

  autonumericInput(
    inputId = "id2",
    label = "Custom Thousands of Dollars Input",
    value = 1234.56,
    align = "right",
    currencySymbol = "$",
    currencySymbolPlacement = "p",
    decimalCharacter = ".",
    digitGroupSeparator = ",",
    divisorWhenUnfocused = 1000,
    symbolWhenUnfocused = "K"
  ),
  verbatimTextOutput("res2"),

  autonumericInput(
    inputId = "id3",
    label = "Custom Millions of Euros Input with Positive Sign",
    value = 12345678910,
    align = "right",
    currencySymbol = " €",
    currencySymbolPlacement = "s",
    decimalCharacter = ",",
    digitGroupSeparator = ".",
    divisorWhenUnfocused = 1000000,
    symbolWhenUnfocused = " (millions)",
    showPositiveSign = TRUE
  ),
  verbatimTextOutput("res3")
)

server <- function(input, output, session) {
  output$res1 <- renderPrint(input$id1)
  output$res2 <- renderPrint(input$id2)
  output$res3 <- renderPrint(input$id3)
}

if (interactive())
  shinyApp(ui, server)


