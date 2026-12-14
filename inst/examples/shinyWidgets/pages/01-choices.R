
# Choices: checkboxes, radio buttons, switches ----------------------------


gallery_page(
  id = "pretty",
  title = "Pretty checkboxes & radios",
  category = "Choices",
  icon = "circle-check",
  description = "Checkboxes, radio buttons, switches and toggles with many styles: shapes, colors, icons and animations.",
  functions = c(
    "prettyCheckbox()", "prettyCheckboxGroup()", "prettyRadioButtons()",
    "prettySwitch()", "prettyToggle()", "updatePrettyCheckboxGroup()"
  ),
  doc = "prettyCheckbox",
  library = list(name = "pretty-checkbox", url = "https://lokesh-coder.github.io/pretty-checkbox/"),

  gallery_example(
    title = "Checkbox",
    ui = function() {
      prettyCheckbox(
        inputId = "pretty_checkbox",
        label = "Click me!",
        value = TRUE,
        status = "success",
        outline = TRUE
      )
    }
  ),

  gallery_example(
    title = "Checkbox with an icon and an animation",
    ui = function() {
      prettyCheckbox(
        inputId = "pretty_checkbox_icon",
        label = "Accept terms",
        icon = icon("check"),
        status = "primary",
        animation = "jelly",
        bigger = TRUE
      )
    }
  ),

  gallery_example(
    title = "Checkbox group",
    ui = function() {
      prettyCheckboxGroup(
        inputId = "pretty_checkbox_group",
        label = "Choose fruits:",
        choices = c("Apple", "Banana", "Cherry", "Kiwi"),
        selected = "Banana",
        status = "danger",
        shape = "curve",
        thick = TRUE,
        animation = "pulse",
        inline = TRUE
      )
    }
  ),

  gallery_example(
    title = "Radio buttons",
    ui = function() {
      prettyRadioButtons(
        inputId = "pretty_radio",
        label = "Size:",
        choices = c("Small", "Medium", "Large"),
        selected = "Medium",
        fill = TRUE,
        status = "primary",
        inline = TRUE
      )
    }
  ),

  gallery_example(
    title = "Switch",
    ui = function() {
      tagList(
        prettySwitch(
          inputId = "pretty_switch",
          label = "Notifications",
          value = TRUE,
          status = "success",
          fill = TRUE
        ),
        prettySwitch(
          inputId = "pretty_switch_slim",
          label = "Slim switch",
          status = "primary",
          slim = TRUE
        )
      )
    },
    value = c("pretty_switch", "pretty_switch_slim")
  ),

  gallery_example(
    title = "Toggle",
    ui = function() {
      prettyToggle(
        inputId = "pretty_toggle",
        label_on = "Yes!",
        label_off = "No...",
        icon_on = icon("check"),
        icon_off = icon("xmark"),
        status_on = "success",
        status_off = "danger",
        outline = TRUE,
        plain = TRUE,
        bigger = TRUE
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    description = "Change the selected values, the choices and the style with updatePrettyCheckboxGroup().",
    ui = function() {
      tagList(
        prettyCheckboxGroup(
          inputId = "pretty_update",
          label = "Months:",
          choices = month.name[1:4],
          status = "info",
          inline = TRUE
        ),
        actionButton(inputId = "pretty_update_all", label = "Select all"),
        actionButton(inputId = "pretty_update_none", label = "Clear"),
        actionButton(inputId = "pretty_update_choices", label = "Next months")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$pretty_update_all, {
        updatePrettyCheckboxGroup(
          inputId = "pretty_update",
          selected = month.name
        )
      })
      observeEvent(input$pretty_update_none, {
        updatePrettyCheckboxGroup(
          inputId = "pretty_update",
          selected = character(0)
        )
      })
      observeEvent(input$pretty_update_choices, {
        updatePrettyCheckboxGroup(
          inputId = "pretty_update",
          choices = month.name[5:8],
          inline = TRUE,
          prettyOptions = list(status = "success", shape = "round")
        )
      })
    }
  )
)




gallery_page(
  id = "awesome",
  title = "Awesome checkboxes & radios",
  category = "Choices",
  icon = "square-check",
  description = "Checkboxes and radio buttons styled with colors matching Bootstrap statuses.",
  functions = c(
    "awesomeCheckbox()", "awesomeCheckboxGroup()", "awesomeRadio()",
    "updateAwesomeCheckboxGroup()", "updateAwesomeRadio()"
  ),
  doc = "awesomeCheckbox",
  library = list(name = "awesome-bootstrap-checkbox", url = "https://github.com/flatlogic/awesome-bootstrap-checkbox"),

  gallery_example(
    title = "Checkbox",
    ui = function() {
      awesomeCheckbox(
        inputId = "awesome_checkbox",
        label = "A single checkbox",
        value = TRUE,
        status = "danger"
      )
    }
  ),

  gallery_example(
    title = "Checkbox group",
    ui = function() {
      awesomeCheckboxGroup(
        inputId = "awesome_checkbox_group",
        label = "Checkboxes with status:",
        choices = c("A", "B", "C"),
        selected = "A",
        inline = TRUE,
        status = "success"
      )
    }
  ),

  gallery_example(
    title = "Radio buttons",
    ui = function() {
      awesomeRadio(
        inputId = "awesome_radio",
        label = "Radio with status:",
        choices = c("A", "B", "C"),
        selected = "B",
        status = "warning"
      )
    }
  ),

  gallery_example(
    title = "Radio buttons as checkboxes",
    ui = function() {
      awesomeRadio(
        inputId = "awesome_radio_checkbox",
        label = "Only one choice, but looks like a checkbox:",
        choices = c("Yes", "No", "Maybe"),
        inline = TRUE,
        checkbox = TRUE
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        awesomeRadio(
          inputId = "awesome_update",
          label = "Choose a letter:",
          choices = c("A", "B", "C"),
          inline = TRUE
        ),
        actionButton(inputId = "awesome_update_c", label = "Select C"),
        actionButton(inputId = "awesome_update_lower", label = "Lowercase choices")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$awesome_update_c, {
        updateAwesomeRadio(
          inputId = "awesome_update",
          selected = "C"
        )
      })
      observeEvent(input$awesome_update_lower, {
        updateAwesomeRadio(
          inputId = "awesome_update",
          choices = c("a", "b", "c"),
          inline = TRUE,
          status = "success"
        )
      })
    }
  )
)




gallery_page(
  id = "checkboxGroupButtons",
  title = "Checkbox group buttons",
  category = "Choices",
  icon = "table-cells-large",
  description = "Select several values with a group of buttons.",
  functions = c("checkboxGroupButtons()", "updateCheckboxGroupButtons()"),
  doc = "checkboxGroupButtons",

  gallery_example(
    title = "Default",
    ui = function() {
      checkboxGroupButtons(
        inputId = "cgb_default",
        label = "Label",
        choices = c("Option 1", "Option 2", "Option 3", "Option 4")
      )
    }
  ),

  gallery_example(
    title = "Status, size and check icons",
    ui = function() {
      checkboxGroupButtons(
        inputId = "cgb_icons",
        label = "Choose a graph:",
        choices = c("Bar plot", "Histogram", "Scatter plot"),
        selected = "Histogram",
        status = "primary",
        size = "sm",
        checkIcon = list(
          yes = icon("square-check"),
          no = icon("square")
        )
      )
    }
  ),

  gallery_example(
    title = "Icons as choices, justified",
    ui = function() {
      checkboxGroupButtons(
        inputId = "cgb_justified",
        label = "Text alignment:",
        choiceNames = list(
          icon("align-left"), icon("align-center"),
          icon("align-right"), icon("align-justify")
        ),
        choiceValues = c("left", "center", "right", "justify"),
        status = "outline-secondary",
        justified = TRUE
      )
    }
  ),

  gallery_example(
    title = "Individual buttons, vertical",
    ui = function() {
      checkboxGroupButtons(
        inputId = "cgb_vertical",
        label = "Toppings:",
        choices = c("Cheese", "Mushrooms", "Onions", "Pepperoni"),
        individual = TRUE,
        direction = "vertical",
        status = "success",
        checkIcon = list(yes = icon("check"))
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    description = "Selected values, choices and disabled state can be updated.",
    ui = function() {
      tagList(
        checkboxGroupButtons(
          inputId = "cgb_update",
          label = "Letters:",
          choices = c("A", "B", "C", "D")
        ),
        actionButton(inputId = "cgb_update_select", label = "Select A & C"),
        actionButton(inputId = "cgb_update_disable", label = "Disable B"),
        actionButton(inputId = "cgb_update_choices", label = "New choices")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$cgb_update_select, {
        updateCheckboxGroupButtons(
          inputId = "cgb_update",
          selected = c("A", "C")
        )
      })
      observeEvent(input$cgb_update_disable, {
        updateCheckboxGroupButtons(
          inputId = "cgb_update",
          disabledChoices = "B"
        )
      })
      observeEvent(input$cgb_update_choices, {
        updateCheckboxGroupButtons(
          inputId = "cgb_update",
          choices = c("E", "F", "G"),
          status = "info"
        )
      })
    }
  )
)




gallery_page(
  id = "radioGroupButtons",
  title = "Radio group buttons",
  category = "Choices",
  icon = "circle-dot",
  description = "Select a single value with a group of buttons.",
  functions = c("radioGroupButtons()", "updateRadioGroupButtons()"),
  doc = "radioGroupButtons",

  gallery_example(
    title = "Default",
    ui = function() {
      radioGroupButtons(
        inputId = "rgb_default",
        label = "Label",
        choices = c("Option 1", "Option 2", "Option 3")
      )
    }
  ),

  gallery_example(
    title = "Status and check icons",
    ui = function() {
      radioGroupButtons(
        inputId = "rgb_icons",
        label = "Choose a distribution:",
        choices = c("Normal", "Uniform", "Exponential"),
        status = "primary",
        checkIcon = list(
          yes = icon("circle-check"),
          no = icon("circle")
        )
      )
    }
  ),

  gallery_example(
    title = "Icons as choices",
    ui = function() {
      radioGroupButtons(
        inputId = "rgb_choice_icons",
        label = "View:",
        choiceNames = list(
          tagList(icon("table"), "Table"),
          tagList(icon("chart-column"), "Chart"),
          tagList(icon("map"), "Map")
        ),
        choiceValues = c("table", "chart", "map"),
        status = "outline-primary",
        justified = TRUE
      )
    }
  ),

  gallery_example(
    title = "Individual buttons, vertical",
    ui = function() {
      radioGroupButtons(
        inputId = "rgb_vertical",
        label = "Plan:",
        choices = c("Free", "Pro", "Enterprise"),
        individual = TRUE,
        direction = "vertical",
        status = "success",
        checkIcon = list(yes = icon("check"))
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        radioGroupButtons(
          inputId = "rgb_update",
          label = "Letters:",
          choices = c("A", "B", "C", "D")
        ),
        actionButton(inputId = "rgb_update_select", label = "Select D"),
        actionButton(inputId = "rgb_update_disable", label = "Disable all"),
        actionButton(inputId = "rgb_update_enable", label = "Enable all")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$rgb_update_select, {
        updateRadioGroupButtons(
          inputId = "rgb_update",
          selected = "D"
        )
      })
      observeEvent(input$rgb_update_disable, {
        updateRadioGroupButtons(
          inputId = "rgb_update",
          disabled = TRUE
        )
      })
      observeEvent(input$rgb_update_enable, {
        updateRadioGroupButtons(
          inputId = "rgb_update",
          disabled = FALSE
        )
      })
    }
  )
)




gallery_page(
  id = "materialSwitch",
  title = "Material switch",
  category = "Choices",
  icon = "toggle-on",
  description = "A toggle switch in the Material Design style, to turn an option on or off.",
  functions = c("materialSwitch()", "updateMaterialSwitch()"),
  doc = "materialSwitch",

  gallery_example(
    title = "Statuses",
    ui = function() {
      tagList(
        materialSwitch(inputId = "material_default", label = "Default"),
        materialSwitch(inputId = "material_primary", label = "Primary", value = TRUE, status = "primary"),
        materialSwitch(inputId = "material_success", label = "Success", value = TRUE, status = "success"),
        materialSwitch(inputId = "material_danger", label = "Danger", value = TRUE, status = "danger")
      )
    },
    value = "material_primary"
  ),

  gallery_example(
    title = "Label on the right, inline",
    ui = function() {
      tagList(
        materialSwitch(
          inputId = "material_right",
          label = "Dark mode",
          status = "info",
          right = TRUE,
          inline = TRUE
        ),
        materialSwitch(
          inputId = "material_right2",
          label = "Autosave",
          status = "info",
          right = TRUE,
          inline = TRUE
        )
      )
    },
    value = c("material_right", "material_right2")
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        materialSwitch(
          inputId = "material_update",
          label = "Updated from the server",
          status = "primary"
        ),
        actionButton(inputId = "material_update_on", label = "On"),
        actionButton(inputId = "material_update_off", label = "Off")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$material_update_on, {
        updateMaterialSwitch(
          session = session,
          inputId = "material_update",
          value = TRUE
        )
      })
      observeEvent(input$material_update_off, {
        updateMaterialSwitch(
          session = session,
          inputId = "material_update",
          value = FALSE
        )
      })
    }
  )
)
