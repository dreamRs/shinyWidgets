
# Sliders & numbers -------------------------------------------------------


gallery_page(
  id = "sliderText",
  title = "sliderTextInput",
  category = "Sliders & numbers",
  icon = "sliders",
  description = "A slider to choose among character values (or any ordered values), for a single value or a range.",
  functions = c("sliderTextInput()", "updateSliderTextInput()"),
  doc = "sliderTextInput",
  library = list(name = "ion.rangeSlider", url = "https://ionden.com/a/plugins/ion.rangeSlider/"),

  gallery_example(
    title = "Single value",
    ui = function() {
      sliderTextInput(
        inputId = "slidertext_single",
        label = "Your opinion:",
        choices = c("Strongly disagree", "Disagree", "Neutral", "Agree", "Strongly agree"),
        selected = "Neutral",
        grid = TRUE
      )
    }
  ),

  gallery_example(
    title = "Range",
    ui = function() {
      sliderTextInput(
        inputId = "slidertext_range",
        label = "Months:",
        choices = month.abb,
        selected = month.abb[c(4, 8)],
        grid = TRUE
      )
    }
  ),

  gallery_example(
    title = "Fixed start, animation",
    ui = function() {
      sliderTextInput(
        inputId = "slidertext_animate",
        label = "Grades:",
        choices = LETTERS[1:6],
        selected = c("A", "C"),
        from_fixed = TRUE,
        animate = animationOptions(
          interval = 800,
          loop = TRUE,
          playButton = icon("play"),
          pauseButton = icon("pause")
        )
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        sliderTextInput(
          inputId = "slidertext_update",
          label = "Months:",
          choices = month.abb,
          selected = "Jan"
        ),
        actionButton(inputId = "slidertext_update_full", label = "Full names, select June"),
        actionButton(inputId = "slidertext_update_abb", label = "Abbreviations, select December")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$slidertext_update_full, {
        updateSliderTextInput(
          session = session,
          inputId = "slidertext_update",
          choices = month.name,
          selected = "June"
        )
      })
      observeEvent(input$slidertext_update_abb, {
        updateSliderTextInput(
          session = session,
          inputId = "slidertext_update",
          choices = month.abb,
          selected = "Dec"
        )
      })
    }
  )
)




gallery_page(
  id = "noUiSlider",
  title = "noUiSliderInput",
  category = "Sliders & numbers",
  icon = "sliders",
  description = "A highly customizable slider: several handles, formatted values, steps, vertical orientation, colors.",
  functions = c("noUiSliderInput()", "wNumbFormat()", "updateNoUiSliderInput()"),
  doc = "noUiSliderInput",
  library = list(name = "noUiSlider", url = "https://refreshless.com/nouislider/"),

  gallery_example(
    title = "Single value",
    ui = function() {
      noUiSliderInput(
        inputId = "nouislider_single",
        label = "Value:",
        min = 0, max = 100,
        value = 40,
        format = wNumbFormat(decimals = 0)
      )
    }
  ),

  gallery_example(
    title = "Range with pips and formatted values",
    ui = function() {
      noUiSliderInput(
        inputId = "nouislider_range",
        label = "Budget:",
        min = 0, max = 10000,
        value = c(2000, 6000),
        step = 500,
        margin = 1000,
        pips = list(mode = "positions", values = c(0, 25, 50, 75, 100), density = 4),
        format = wNumbFormat(decimals = 0, thousand = " ", suffix = " €"),
        color = "#2E8B57"
      )
    }
  ),

  gallery_example(
    title = "Several handles",
    ui = function() {
      noUiSliderInput(
        inputId = "nouislider_handles",
        label = "Thresholds:",
        min = 0, max = 100,
        value = c(20, 50, 80),
        connect = c(TRUE, FALSE, TRUE, FALSE),
        format = wNumbFormat(decimals = 0)
      )
    }
  ),

  gallery_example(
    title = "Vertical",
    ui = function() {
      noUiSliderInput(
        inputId = "nouislider_vertical",
        label = "Volume:",
        min = 0, max = 10,
        value = 7,
        step = 1,
        orientation = "vertical",
        direction = "rtl",
        height = "200px",
        color = "#BF616A",
        format = wNumbFormat(decimals = 0)
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        noUiSliderInput(
          inputId = "nouislider_update",
          label = "Range:",
          min = 0, max = 100,
          value = c(25, 75),
          format = wNumbFormat(decimals = 0)
        ),
        actionButton(inputId = "nouislider_update_value", label = "Set 10 - 90"),
        actionButton(inputId = "nouislider_update_range", label = "Range 0 - 1000"),
        actionButton(inputId = "nouislider_update_disable", label = "Disable")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$nouislider_update_value, {
        updateNoUiSliderInput(inputId = "nouislider_update", value = c(10, 90))
      })
      observeEvent(input$nouislider_update_range, {
        updateNoUiSliderInput(inputId = "nouislider_update", range = c(0, 1000))
      })
      observeEvent(input$nouislider_update_disable, {
        updateNoUiSliderInput(inputId = "nouislider_update", disable = TRUE)
      })
    }
  )
)




gallery_page(
  id = "numericRange",
  title = "numericRangeInput",
  category = "Sliders & numbers",
  icon = "arrows-left-right",
  description = "Two numeric inputs to define a range of values.",
  functions = c("numericRangeInput()", "updateNumericRangeInput()"),
  doc = "numericRangeInput",

  gallery_example(
    title = "Default",
    ui = function() {
      numericRangeInput(
        inputId = "numrange_default",
        label = "Price range:",
        value = c(100, 400),
        min = 0, max = 1000,
        step = 50
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        numericRangeInput(
          inputId = "numrange_update",
          label = "Range:",
          value = c(0, 10)
        ),
        actionButton(inputId = "numrange_update_btn", label = "Set 50 to 100")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$numrange_update_btn, {
        updateNumericRangeInput(
          inputId = "numrange_update",
          value = c(50, 100)
        )
      })
    }
  )
)




gallery_page(
  id = "numericInputIcon",
  title = "numericInputIcon",
  category = "Sliders & numbers",
  icon = "hashtag",
  description = "A numeric input with icons or text before and/or after, and a message when the value is out of bounds.",
  functions = c("numericInputIcon()", "updateNumericInputIcon()"),
  doc = "numericInputIcon",

  gallery_example(
    title = "Icons on each side",
    ui = function() {
      tagList(
        numericInputIcon(
          inputId = "numicon_left",
          label = "Price:",
          value = 15,
          icon = icon("euro-sign")
        ),
        numericInputIcon(
          inputId = "numicon_both",
          label = "Discount:",
          value = 10,
          icon = list("Up to", icon("percent"))
        )
      )
    },
    value = c("numicon_left", "numicon_both")
  ),

  gallery_example(
    title = "Minimum, maximum and help text",
    description = "Enter a value greater than 100 to see the help text.",
    ui = function() {
      numericInputIcon(
        inputId = "numicon_minmax",
        label = "Percentage:",
        value = 50,
        min = 0, max = 100,
        icon = list(NULL, icon("percent")),
        help_text = "Value must be between 0 and 100"
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        numericInputIcon(
          inputId = "numicon_update",
          label = "Temperature:",
          value = 20,
          icon = list(NULL, "°C")
        ),
        actionButton(inputId = "numicon_update_f", label = "Fahrenheit"),
        actionButton(inputId = "numicon_update_c", label = "Celsius")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$numicon_update_f, {
        updateNumericInputIcon(
          inputId = "numicon_update",
          value = 68,
          icon = list(NULL, "°F")
        )
      })
      observeEvent(input$numicon_update_c, {
        updateNumericInputIcon(
          inputId = "numicon_update",
          value = 20,
          icon = list(NULL, "°C")
        )
      })
    }
  )
)




gallery_page(
  id = "autonumeric",
  title = "Formatted numbers",
  category = "Sliders & numbers",
  icon = "money-bill",
  description = "Inputs formatting numbers as the user types: currencies, thousands separators, decimals, percentages.",
  functions = c(
    "autonumericInput()", "currencyInput()", "formatNumericInput()",
    "updateAutonumericInput()", "updateCurrencyInput()"
  ),
  doc = "autonumericInput",
  library = list(name = "autoNumeric", url = "https://autonumeric.org/"),

  gallery_example(
    title = "Custom format",
    ui = function() {
      autonumericInput(
        inputId = "autonum_custom",
        label = "Amount:",
        value = 1234567.89,
        currencySymbol = " €",
        currencySymbolPlacement = "s",
        decimalCharacter = ",",
        digitGroupSeparator = " ",
        decimalPlaces = 2
      )
    }
  ),

  gallery_example(
    title = "Limits and wheel",
    description = "Value between 0 and 100, use the mouse wheel to change it.",
    ui = function() {
      autonumericInput(
        inputId = "autonum_limits",
        label = "Score:",
        value = 50,
        minimumValue = 0,
        maximumValue = 100,
        decimalPlaces = 0,
        modifyValueOnWheel = TRUE
      )
    }
  ),

  gallery_example(
    title = "Currencies and predefined formats",
    ui = function() {
      tagList(
        currencyInput(
          inputId = "currency_euro",
          label = "Euro:",
          value = 1234,
          format = "euro",
          align = "right"
        ),
        currencyInput(
          inputId = "currency_dollar",
          label = "Dollar:",
          value = 1234,
          format = "dollar",
          align = "right"
        ),
        formatNumericInput(
          inputId = "format_percent",
          label = "Percentage:",
          value = 12.5,
          format = "percentageEU2dec",
          align = "right"
        )
      )
    },
    value = c("currency_euro", "currency_dollar", "format_percent")
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        currencyInput(
          inputId = "currency_update",
          label = "Price:",
          value = 100,
          format = "euro",
          align = "right"
        ),
        actionButton(inputId = "currency_update_dollar", label = "In dollars"),
        actionButton(inputId = "currency_update_value", label = "Set 999.99")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$currency_update_dollar, {
        updateCurrencyInput(
          inputId = "currency_update",
          label = "Price (USD):",
          format = "dollar"
        )
      })
      observeEvent(input$currency_update_value, {
        updateCurrencyInput(
          inputId = "currency_update",
          value = 999.99
        )
      })
    }
  )
)
