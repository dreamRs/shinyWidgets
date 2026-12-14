
# Selects: drop-down menus, lists and trees -------------------------------


gallery_page(
  id = "pickerInput",
  title = "pickerInput",
  category = "Selects",
  icon = "caret-down",
  description = "A select menu with search, actions to select or deselect all, option groups, icons and custom content.",
  functions = c("pickerInput()", "pickerOptions()", "updatePickerInput()"),
  doc = "pickerInput",
  library = list(name = "bootstrap-select", url = "https://developer.snapappointments.com/bootstrap-select/"),

  gallery_example(
    title = "Default",
    ui = function() {
      pickerInput(
        inputId = "picker_default",
        label = "A label",
        choices = c("a", "b", "c", "d")
      )
    }
  ),

  gallery_example(
    title = "Multiple, with select all and search",
    ui = function() {
      pickerInput(
        inputId = "picker_multiple",
        label = "Select/deselect all + search",
        choices = state.name,
        multiple = TRUE,
        options = pickerOptions(
          actionsBox = TRUE,
          liveSearch = TRUE,
          size = 8,
          selectedTextFormat = "count > 3"
        )
      )
    }
  ),

  gallery_example(
    title = "Option groups and limits",
    description = "Maximum 1 choice per group, 3 in total.",
    ui = function() {
      pickerInput(
        inputId = "picker_groups",
        label = "Select months",
        choices = list(
          Winter = month.name[c(12, 1, 2)],
          Spring = month.name[3:5],
          Summer = month.name[6:8],
          Fall = month.name[9:11]
        ),
        multiple = TRUE,
        options = pickerOptions(maxOptions = 3),
        choicesOpt = list(
          subtext = rep(c("(cold)", "", "(warm)", ""), each = 3)
        )
      )
    }
  ),

  gallery_example(
    title = "Styles, icons and custom content",
    ui = function() {
      tagList(
        pickerInput(
          inputId = "picker_style",
          label = "Button style",
          choices = c("Primary", "Success", "Danger"),
          options = pickerOptions(style = "btn-primary")
        ),
        pickerInput(
          inputId = "picker_content",
          label = "Custom content",
          choices = c("success", "warning", "danger"),
          choicesOpt = list(
            content = sprintf(
              "<span class='badge text-bg-%s'>%s</span>",
              c("success", "warning", "danger"),
              c("All good", "Take care", "Alert")
            )
          )
        )
      )
    },
    value = c("picker_style", "picker_content")
  ),

  gallery_example(
    title = "Disabled choices",
    ui = function() {
      pickerInput(
        inputId = "picker_disabled",
        label = "Some choices can't be selected",
        choices = c("Available", "Out of stock", "Available too"),
        choicesOpt = list(
          disabled = c(FALSE, TRUE, FALSE),
          style = c("", "color: #aaa;", "")
        )
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    description = "Choices depend on another input.",
    ui = function() {
      tagList(
        radioGroupButtons(
          inputId = "picker_update_source",
          label = "Letters case:",
          choices = c("Uppercase", "Lowercase"),
          size = "sm"
        ),
        pickerInput(
          inputId = "picker_update",
          label = "Letters",
          choices = LETTERS[1:6],
          multiple = TRUE
        )
      )
    },
    value = "picker_update",
    server = function(input, output, session) {
      observeEvent(input$picker_update_source, {
        choices <- if (input$picker_update_source == "Lowercase") letters[1:6] else LETTERS[1:6]
        updatePickerInput(
          session = session,
          inputId = "picker_update",
          choices = choices,
          selected = choices[1:2]
        )
      }, ignoreInit = TRUE)
    }
  )
)




gallery_page(
  id = "virtualSelect",
  title = "virtualSelectInput",
  category = "Selects",
  icon = "square-caret-down",
  description = "A fast select menu for long lists of choices, with search, option groups, descriptions and tags.",
  functions = c("virtualSelectInput()", "prepare_choices()", "updateVirtualSelect()"),
  doc = "virtualSelectInput",
  library = list(name = "virtual-select", url = "https://sa-si-dev.github.io/virtual-select/"),

  gallery_example(
    title = "Default",
    ui = function() {
      virtualSelectInput(
        inputId = "vs_default",
        label = "Single select:",
        choices = month.name,
        width = "100%",
        dropboxWrapper = "body"
      )
    }
  ),

  gallery_example(
    title = "Multiple with search and tags",
    ui = function() {
      virtualSelectInput(
        inputId = "vs_multiple",
        label = "Multiple select:",
        choices = state.name,
        multiple = TRUE,
        search = TRUE,
        showValueAsTags = TRUE,
        width = "100%",
        dropboxWrapper = "body"
      )
    }
  ),

  gallery_example(
    title = "Option groups",
    ui = function() {
      virtualSelectInput(
        inputId = "vs_groups",
        label = "Select months:",
        choices = list(
          Winter = month.name[c(12, 1, 2)],
          Spring = month.name[3:5],
          Summer = month.name[6:8],
          Fall = month.name[9:11]
        ),
        multiple = TRUE,
        width = "100%",
        dropboxWrapper = "body"
      )
    }
  ),

  gallery_example(
    title = "Choices from a data.frame, with descriptions",
    ui = function() {
      virtualSelectInput(
        inputId = "vs_prepare",
        label = "Select a car:",
        choices = prepare_choices(
          .data = data.frame(
            model = rownames(mtcars),
            cyl = paste(mtcars$cyl, "cylinders"),
            hp = paste(mtcars$hp, "hp")
          ),
          label = model,
          value = model,
          group_by = cyl,
          description = hp
        ),
        search = TRUE,
        hasOptionDescription = TRUE,
        width = "100%",
        dropboxWrapper = "body"
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        virtualSelectInput(
          inputId = "vs_update",
          label = "Letters:",
          choices = LETTERS,
          multiple = TRUE,
          width = "100%",
          dropboxWrapper = "body"
        ),
        actionButton(inputId = "vs_update_select", label = "Select vowels"),
        actionButton(inputId = "vs_update_disable", label = "Disable vowels"),
        actionButton(inputId = "vs_update_open", label = "Open menu")
      )
    },
    server = function(input, output, session) {
      vowels <- c("A", "E", "I", "O", "U", "Y")
      observeEvent(input$vs_update_select, {
        updateVirtualSelect(inputId = "vs_update", selected = vowels)
      })
      observeEvent(input$vs_update_disable, {
        updateVirtualSelect(inputId = "vs_update", disabledChoices = vowels)
      })
      observeEvent(input$vs_update_open, {
        updateVirtualSelect(inputId = "vs_update", open = TRUE)
      })
    }
  )
)




gallery_page(
  id = "slimSelect",
  title = "slimSelectInput",
  category = "Selects",
  icon = "list",
  description = "A lightweight select menu with search, deselection and HTML content for choices.",
  functions = c("slimSelectInput()", "prepare_slim_choices()", "updateSlimSelect()"),
  doc = "slimSelectInput",
  library = list(name = "slim-select", url = "https://slimselectjs.com/"),

  gallery_example(
    title = "Default",
    ui = function() {
      slimSelectInput(
        inputId = "slim_default",
        label = "Single select:",
        choices = month.name,
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Multiple, keep order of selection",
    ui = function() {
      slimSelectInput(
        inputId = "slim_multiple",
        label = "Multiple select:",
        choices = month.name,
        multiple = TRUE,
        placeholder = "Select months",
        keepOrder = TRUE,
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "HTML choices from a data.frame",
    ui = function() {
      slimSelectInput(
        inputId = "slim_html",
        label = "Select a fruit:",
        choices = prepare_slim_choices(
          .data = data.frame(
            name = c("Apple", "Banana", "Kiwi"),
            color = c("firebrick", "goldenrod", "olivedrab")
          ),
          label = name,
          value = name,
          html = sprintf("<span style='color: %s; font-weight: bold;'>%s</span>", color, name)
        ),
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        slimSelectInput(
          inputId = "slim_update",
          label = "Letters:",
          choices = LETTERS[1:5],
          multiple = TRUE,
          width = "100%"
        ),
        actionButton(inputId = "slim_update_select", label = "Select B & D"),
        actionButton(inputId = "slim_update_choices", label = "Lowercase choices"),
        actionButton(inputId = "slim_update_disable", label = "Disable")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$slim_update_select, {
        updateSlimSelect(inputId = "slim_update", selected = c("B", "D"))
      })
      observeEvent(input$slim_update_choices, {
        updateSlimSelect(inputId = "slim_update", choices = letters[1:5])
      })
      observeEvent(input$slim_update_disable, {
        updateSlimSelect(inputId = "slim_update", disable = TRUE)
      })
    }
  )
)




gallery_page(
  id = "multiInput",
  title = "multiInput",
  category = "Selects",
  icon = "right-left",
  description = "Move choices between two lists to select them, with a search field.",
  functions = c("multiInput()", "updateMultiInput()"),
  doc = "multiInput",
  library = list(name = "multi.js", url = "https://github.com/fabianlindfors/multi.js"),

  gallery_example(
    title = "Default",
    wide = TRUE,
    ui = function() {
      multiInput(
        inputId = "multi_default",
        label = "Countries:",
        choices = c(
          "Belgium", "Canada", "France", "Germany", "Italy",
          "Japan", "Netherlands", "Spain", "Switzerland", "United Kingdom"
        ),
        selected = "France",
        width = "100%",
        options = list(
          enable_search = TRUE,
          non_selected_header = "Choose between:",
          selected_header = "You have selected:"
        )
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    wide = TRUE,
    ui = function() {
      tagList(
        multiInput(
          inputId = "multi_update",
          label = "Months:",
          choices = month.name,
          width = "100%"
        ),
        actionButton(inputId = "multi_update_summer", label = "Select summer months"),
        actionButton(inputId = "multi_update_clear", label = "Clear")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$multi_update_summer, {
        updateMultiInput(
          session = session,
          inputId = "multi_update",
          selected = month.name[6:8]
        )
      })
      observeEvent(input$multi_update_clear, {
        updateMultiInput(
          session = session,
          inputId = "multi_update",
          selected = character(0)
        )
      })
    }
  )
)




gallery_page(
  id = "treeInput",
  title = "treeInput",
  category = "Selects",
  icon = "folder-tree",
  description = "Select values in a hierarchical tree with checkboxes.",
  functions = c("treeInput()", "create_tree()", "updateTreeInput()"),
  doc = "treeInput",
  library = list(name = "treejs", url = "https://github.com/daweilv/treejs"),

  gallery_example(
    title = "Tree from a data.frame",
    ui = function() {
      cities <- data.frame(
        continent = c("America", "America", "America", "Europe", "Europe", "Europe"),
        country = c("Canada", "Canada", "USA", "France", "France", "Italy"),
        city = c("Montréal", "Québec", "San Francisco", "Paris", "Lyon", "Rome")
      )
      treeInput(
        inputId = "tree_default",
        label = "Select cities:",
        choices = create_tree(cities),
        selected = "San Francisco",
        returnValue = "text",
        closeDepth = 1
      )
    }
  ),

  gallery_example(
    title = "Return IDs, update from server",
    ui = function() {
      cities <- data.frame(
        continent = c("America", "America", "Europe", "Europe"),
        country = c("Canada", "USA", "France", "Italy"),
        city = c("Montréal", "San Francisco", "Paris", "Rome"),
        city_id = c("MTL", "SFO", "PAR", "ROM")
      )
      tagList(
        treeInput(
          inputId = "tree_update",
          label = "Select cities:",
          choices = create_tree(cities, levels = c("continent", "country", "city"), levels_id = c("continent", "country", "city_id")),
          returnValue = "id",
          closeDepth = 0
        ),
        actionButton(inputId = "tree_update_europe", label = "Select Paris & Rome"),
        actionButton(inputId = "tree_update_clear", label = "Clear")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$tree_update_europe, {
        updateTreeInput(inputId = "tree_update", selected = c("PAR", "ROM"))
      })
      observeEvent(input$tree_update_clear, {
        updateTreeInput(inputId = "tree_update", selected = character(0))
      })
    }
  )
)




gallery_page(
  id = "quercusInput",
  title = "quercusInput",
  category = "Selects",
  icon = "sitemap",
  description = "A tree view with search, single or multiple selection, and checkboxes.",
  functions = c("quercusInput()", "create_tree()", "updateQuercusInput()"),
  doc = "quercusInput",
  library = list(name = "quercus.js", url = "https://github.com/stefaneichert/quercus.js"),

  gallery_example(
    title = "Search and multiple selection",
    ui = function() {
      cities <- data.frame(
        continent = c("America", "America", "America", "Europe", "Europe", "Europe"),
        country = c("Canada", "Canada", "USA", "France", "France", "Italy"),
        city = c("Montréal", "Québec", "San Francisco", "Paris", "Lyon", "Rome")
      )
      quercusInput(
        inputId = "quercus_default",
        label = "Select cities:",
        choices = create_tree(cities),
        searchEnabled = TRUE,
        multiSelectEnabled = TRUE,
        initiallyExpanded = TRUE,
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Checkboxes, children selected with their parent",
    ui = function() {
      cities <- data.frame(
        continent = c("America", "America", "Europe", "Europe"),
        country = c("Canada", "USA", "France", "Italy")
      )
      quercusInput(
        inputId = "quercus_checkbox",
        label = "Select countries:",
        choices = create_tree(cities),
        checkboxSelectionEnabled = TRUE,
        cascadeSelectChildren = TRUE,
        initiallyExpanded = TRUE,
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      cities <- data.frame(
        continent = c("America", "America", "Europe", "Europe"),
        country = c("Canada", "USA", "France", "Italy")
      )
      tagList(
        quercusInput(
          inputId = "quercus_update",
          label = "Select countries:",
          choices = create_tree(cities),
          multiSelectEnabled = TRUE,
          initiallyExpanded = TRUE,
          width = "100%"
        ),
        actionButton(inputId = "quercus_update_europe", label = "Select France & Italy"),
        actionButton(inputId = "quercus_update_clear", label = "Clear")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$quercus_update_europe, {
        updateQuercusInput(inputId = "quercus_update", selected = c("France", "Italy"))
      })
      observeEvent(input$quercus_update_clear, {
        updateQuercusInput(inputId = "quercus_update", selected = character(0))
      })
    }
  )
)
