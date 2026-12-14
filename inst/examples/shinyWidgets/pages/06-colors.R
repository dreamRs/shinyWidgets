
# Colors ------------------------------------------------------------------


gallery_page(
  id = "colorPickr",
  title = "colorPickr",
  category = "Colors",
  icon = "palette",
  description = "A color picker with swatches, opacity, several themes and display modes.",
  functions = c("colorPickr()", "updateColorPickr()"),
  doc = "colorPickr",
  library = list(name = "Pickr", url = "https://github.com/simonwep/pickr"),

  gallery_example(
    title = "Default",
    ui = function() {
      colorPickr(
        inputId = "pickr_default",
        label = "Pick a color:",
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Swatches and opacity, update on change",
    ui = function() {
      colorPickr(
        inputId = "pickr_swatches",
        label = "Pick a color:",
        selected = "#2E8B57",
        swatches = c("#112446", "#4C566A", "#2E8B57", "#EBCB8B", "#BF616A", "#B48EAD"),
        opacity = TRUE,
        update = "change",
        theme = "monolith",
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Inline, swatches only",
    ui = function() {
      colorPickr(
        inputId = "pickr_inline",
        label = "Choose a color:",
        selected = "#440154",
        swatches = c("#440154", "#3B528B", "#21908C", "#5DC863", "#FDE725"),
        update = "change",
        preview = FALSE,
        hue = FALSE,
        interaction = list(
          hex = FALSE,
          rgba = FALSE,
          input = FALSE,
          save = FALSE,
          clear = FALSE
        ),
        pickr_width = "245px",
        inline = TRUE
      )
    }
  ),

  gallery_example(
    title = "As a button",
    ui = function() {
      colorPickr(
        inputId = "pickr_button",
        label = "Background color:",
        selected = "#EBCB8B",
        useAsButton = TRUE,
        theme = "nano"
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        colorPickr(
          inputId = "pickr_update",
          label = "Color:",
          width = "100%"
        ),
        actionButton(inputId = "pickr_update_red", label = "Red"),
        actionButton(inputId = "pickr_update_blue", label = "Blue"),
        actionButton(inputId = "pickr_update_disable", label = "Disable")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$pickr_update_red, {
        updateColorPickr(inputId = "pickr_update", value = "#BF616A")
      })
      observeEvent(input$pickr_update_blue, {
        updateColorPickr(inputId = "pickr_update", value = "#5E81AC")
      })
      observeEvent(input$pickr_update_disable, {
        updateColorPickr(inputId = "pickr_update", action = "disable")
      })
    }
  )
)




gallery_page(
  id = "spectrumInput",
  title = "spectrumInput",
  category = "Colors",
  icon = "droplet",
  description = "Choose a color in one or several palettes, with a full color picker if needed.",
  functions = c("spectrumInput()", "updateSpectrumInput()"),
  doc = "spectrumInput",
  library = list(name = "Spectrum", url = "https://bgrins.github.io/spectrum/"),

  gallery_example(
    title = "Palettes",
    ui = function() {
      spectrumInput(
        inputId = "spectrum_palettes",
        label = "Pick a color:",
        choices = list(
          list("black", "white", "grey"),
          list("#112446", "#4C566A", "#5E81AC", "#88C0D0"),
          list("#BF616A", "#D08770", "#EBCB8B", "#A3BE8C", "#B48EAD")
        ),
        options = list(`toggle-palette-more-text` = "Show more"),
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Flat, update on drag stop",
    ui = function() {
      spectrumInput(
        inputId = "spectrum_flat",
        label = "Pick a color:",
        flat = TRUE,
        update_on = "dragstop",
        options = list(`show-buttons` = FALSE)
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        spectrumInput(
          inputId = "spectrum_update",
          label = "Color:",
          choices = list(list("#112446", "#BF616A", "#A3BE8C")),
          width = "100%"
        ),
        actionButton(inputId = "spectrum_update_green", label = "Green")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$spectrum_update_green, {
        updateSpectrumInput(
          session = session,
          inputId = "spectrum_update",
          selected = "#A3BE8C"
        )
      })
    }
  )
)




gallery_page(
  id = "colorSelector",
  title = "colorSelectorInput",
  category = "Colors",
  icon = "swatchbook",
  description = "Choose one or several colors among a set of colors or named palettes.",
  functions = c("colorSelectorInput()"),
  doc = "colorSelectorInput",

  gallery_example(
    title = "Single color",
    ui = function() {
      colorSelectorInput(
        inputId = "colorselector_radio",
        label = "Pick a color:",
        choices = c("#112446", "#4C566A", "#5E81AC", "#88C0D0", "#BF616A", "#D08770", "#EBCB8B", "#A3BE8C"),
        ncol = 4
      )
    }
  ),

  gallery_example(
    title = "Several colors, named palettes",
    ui = function() {
      colorSelectorInput(
        inputId = "colorselector_checkbox",
        label = "Pick colors:",
        choices = list(
          "Blues" = list("#DEEBF7", "#9ECAE1", "#3182BD"),
          "Greens" = list("#E5F5E0", "#A1D99B", "#31A354"),
          "Reds" = list("#FEE0D2", "#FC9272", "#DE2D26")
        ),
        mode = "checkbox",
        display_label = TRUE
      )
    }
  )
)
