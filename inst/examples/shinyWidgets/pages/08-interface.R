
# Interface components ----------------------------------------------------


gallery_page(
  id = "dropdowns",
  title = "Dropdowns",
  category = "Interface",
  icon = "square-caret-down",
  description = "Buttons opening a menu that can contain anything: inputs, outputs, text.",
  functions = c("dropdownButton()", "dropdown()", "toggleDropdownButton()"),
  doc = "dropdownButton",

  gallery_example(
    title = "dropdownButton",
    ui = function() {
      dropdownButton(
        inputId = "dropdown_button",
        tags$h4("Plot options"),
        selectInput(inputId = "dropdown_button_var", label = "Variable:", choices = names(iris)[1:4]),
        sliderInput(inputId = "dropdown_button_bins", label = "Bins:", min = 5, max = 50, value = 20),
        circle = TRUE,
        status = "primary",
        icon = icon("gear"),
        width = "300px",
        tooltip = tooltipOptions(title = "Click to see options")
      )
    },
    value = c("dropdown_button", "dropdown_button_var", "dropdown_button_bins")
  ),

  gallery_example(
    title = "dropdown, animated",
    ui = function() {
      dropdown(
        inputId = "dropdown_animated",
        tags$h4("Filters"),
        pickerInput(
          inputId = "dropdown_animated_picker",
          label = "Species:",
          choices = levels(iris$Species),
          multiple = TRUE
        ),
        style = "unite",
        icon = icon("filter"),
        label = "Filters",
        status = "danger",
        width = "300px",
        animate = animateOptions(
          enter = animations$fading_entrances$fadeInLeftBig,
          exit = animations$fading_exits$fadeOutRightBig
        )
      )
    },
    value = c("dropdown_animated", "dropdown_animated_picker")
  ),

  gallery_example(
    title = "Open and close from server",
    ui = function() {
      tagList(
        dropdownButton(
          inputId = "dropdown_toggle",
          "Opened from the server!",
          label = "Menu",
          circle = FALSE,
          inline = TRUE
        ),
        actionButton(inputId = "dropdown_toggle_btn", label = "Toggle menu")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$dropdown_toggle_btn, {
        toggleDropdownButton(inputId = "dropdown_toggle")
      })
    }
  )
)




gallery_page(
  id = "dropMenu",
  title = "dropMenu",
  category = "Interface",
  icon = "message",
  description = "Attach a menu or a popover to any element: button, text, icon...",
  functions = c("dropMenu()", "showDropMenu()", "hideDropMenu()", "enableDropMenu()", "disableDropMenu()"),
  doc = "dropMenu",
  library = list(name = "Tippy.js", url = "https://atomiks.github.io/tippyjs/"),

  gallery_example(
    title = "Menu on a button",
    description = "input$<button id>_dropmenu tells if the menu is open.",
    ui = function() {
      dropMenu(
        actionButton(inputId = "dropmenu_btn", label = "Open menu", icon = icon("bars")),
        tags$h5("Content of the menu"),
        textInput(inputId = "dropmenu_text", label = "Some text:"),
        placement = "bottom-start",
        theme = "light-border"
      )
    },
    value = c("dropmenu_btn_dropmenu", "dropmenu_text")
  ),

  gallery_example(
    title = "Themes and placement",
    value = FALSE,
    ui = function() {
      tagList(
        dropMenu(
          actionButton(inputId = "dropmenu_material", label = "Material, right"),
          "A menu with the material theme",
          placement = "right",
          theme = "material"
        ),
        dropMenu(
          actionButton(inputId = "dropmenu_translucent", label = "Translucent, top"),
          "A menu with the translucent theme",
          placement = "top",
          theme = "translucent"
        )
      )
    }
  ),

  gallery_example(
    title = "Control from server",
    description = "The menu's id is the id of the tag it is attached to, followed by '_dropmenu': here 'dm_target_dropmenu'.",
    ui = function() {
      tagList(
        dropMenu(
          actionButton(inputId = "dm_target", label = "Controlled menu"),
          "Only closeable from the server",
          placement = "top",
          hideOnClick = FALSE
        ),
        actionButton(inputId = "dm_show", label = "Show"),
        actionButton(inputId = "dm_hide", label = "Hide"),
        actionButton(inputId = "dm_disable", label = "Disable"),
        actionButton(inputId = "dm_enable", label = "Enable")
      )
    },
    value = "dm_target_dropmenu",
    server = function(input, output, session) {
      observeEvent(input$dm_show, {
        showDropMenu(id = "dm_target_dropmenu")
      })
      observeEvent(input$dm_hide, {
        hideDropMenu(id = "dm_target_dropmenu")
      })
      observeEvent(input$dm_disable, {
        disableDropMenu(id = "dm_target_dropmenu")
      })
      observeEvent(input$dm_enable, {
        enableDropMenu(id = "dm_target_dropmenu")
      })
    }
  )
)




gallery_page(
  id = "sweetalert",
  title = "Sweet alerts & toasts",
  category = "Interface",
  icon = "bell",
  description = "Beautiful alerts, confirmation dialogs, input dialogs, progress bars and toast notifications triggered from the server.",
  functions = c(
    "show_alert()", "ask_confirmation()", "inputSweetAlert()",
    "progressSweetAlert()", "show_toast()", "execute_safely()"
  ),
  doc = "sweetalert",
  library = list(name = "SweetAlert2", url = "https://sweetalert2.github.io/"),

  gallery_example(
    title = "Alerts",
    value = FALSE,
    ui = function() {
      tagList(
        actionButton(inputId = "sa_success", label = "Success", class = "btn-success"),
        actionButton(inputId = "sa_error", label = "Error", class = "btn-danger"),
        actionButton(inputId = "sa_info", label = "Info", class = "btn-info"),
        actionButton(inputId = "sa_html", label = "HTML content")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$sa_success, {
        show_alert(title = "Success!", text = "All in order", type = "success")
      })
      observeEvent(input$sa_error, {
        show_alert(title = "Error...", text = "Oups, something went wrong", type = "error")
      })
      observeEvent(input$sa_info, {
        show_alert(title = "Information", text = "Something helpful", type = "info")
      })
      observeEvent(input$sa_html, {
        show_alert(
          title = "With HTML",
          text = tags$div(
            tags$p("Alerts can contain", tags$b("HTML tags"), "and even inputs:"),
            textInput(inputId = "sa_html_text", label = NULL, placeholder = "Type here")
          ),
          html = TRUE
        )
      })
    }
  ),

  gallery_example(
    title = "Confirmation",
    ui = function() {
      actionButton(inputId = "sa_confirm_btn", label = "Delete everything", icon = icon("trash"))
    },
    value = "sa_confirm",
    server = function(input, output, session) {
      observeEvent(input$sa_confirm_btn, {
        ask_confirmation(
          inputId = "sa_confirm",
          title = "Are you sure?",
          text = "This can't be undone",
          type = "warning",
          btn_labels = c("Cancel", "Yes, delete"),
          btn_colors = c("#4C566A", "#BF616A")
        )
      })
    }
  ),

  gallery_example(
    title = "Ask for a value",
    ui = function() {
      actionButton(inputId = "sa_input_btn", label = "What's your name?")
    },
    value = "sa_input",
    server = function(input, output, session) {
      observeEvent(input$sa_input_btn, {
        inputSweetAlert(
          inputId = "sa_input",
          title = "What's your name?",
          input = "text",
          inputPlaceholder = "e.g.: Victor"
        )
      })
    }
  ),

  gallery_example(
    title = "Progress bar",
    ui = function() {
      tagList(
        useSweetAlert(),
        actionButton(inputId = "sa_progress_btn", label = "Launch a long calculation")
      )
    },
    value = FALSE,
    server = function(input, output, session) {
      observeEvent(input$sa_progress_btn, {
        progressSweetAlert(
          id = "sa_progress",
          title = "Work in progress",
          display_pct = TRUE,
          value = 0
        )
        for (i in seq_len(20)) {
          Sys.sleep(0.1)
          updateProgressBar(id = "sa_progress", value = i * 5)
        }
        closeSweetAlert()
        shinyWidgets::show_toast(title = "Calculation completed!", type = "success")
      })
    }
  ),

  gallery_example(
    title = "Toasts",
    value = FALSE,
    ui = function() {
      tagList(
        actionButton(inputId = "toast_default", label = "Default toast"),
        actionButton(inputId = "toast_warning", label = "Warning, top", icon = icon("triangle-exclamation"))
      )
    },
    server = function(input, output, session) {
      observeEvent(input$toast_default, {
        shinyWidgets::show_toast(title = "Notification", text = "An important message")
      })
      observeEvent(input$toast_warning, {
        shinyWidgets::show_toast(
          title = "Careful",
          text = "Something needs your attention",
          type = "warning",
          position = "top",
          timer = 5000
        )
      })
    }
  ),

  gallery_example(
    title = "Catch errors",
    description = "execute_safely() displays an alert instead of crashing the application.",
    value = FALSE,
    ui = function() {
      actionButton(inputId = "safely_btn", label = "Run code with an error", icon = icon("bug"))
    },
    server = function(input, output, session) {
      observeEvent(input$safely_btn, {
        execute_safely({
          stop("Impossible to read the file")
        })
      })
    }
  )
)




gallery_page(
  id = "progressBar",
  title = "progressBar",
  category = "Interface",
  icon = "bars-progress",
  description = "Progress bars updated from the server, with status, title, percentage or custom range.",
  functions = c("progressBar()", "updateProgressBar()"),
  doc = "progress-bar",

  gallery_example(
    title = "Default, with percentage",
    value = FALSE,
    ui = function() {
      tagList(
        progressBar(id = "pb_default", value = 50, display_pct = TRUE),
        sliderInput(inputId = "pb_default_value", label = "Value:", min = 0, max = 100, value = 50)
      )
    },
    server = function(input, output, session) {
      observeEvent(input$pb_default_value, {
        updateProgressBar(id = "pb_default", value = input$pb_default_value)
      })
    }
  ),

  gallery_example(
    title = "Status changing with the value",
    value = FALSE,
    ui = function() {
      tagList(
        progressBar(id = "pb_status", value = 20, title = "Disk usage", display_pct = TRUE, striped = TRUE),
        sliderInput(inputId = "pb_status_value", label = "Value:", min = 0, max = 100, value = 20)
      )
    },
    server = function(input, output, session) {
      observeEvent(input$pb_status_value, {
        value <- input$pb_status_value
        status <- if (value < 50) "success" else if (value < 80) "warning" else "danger"
        updateProgressBar(id = "pb_status", value = value, status = status)
      })
    }
  ),

  gallery_example(
    title = "Total and custom range",
    value = FALSE,
    ui = function() {
      tagList(
        progressBar(id = "pb_total", value = 1500, total = 5000, title = "Files processed", status = "info"),
        progressBar(id = "pb_range", value = 10, range_value = c(-50, 50), display_pct = TRUE, unit_mark = "°C", title = "Temperature")
      )
    }
  )
)




gallery_page(
  id = "statiCard",
  title = "statiCard",
  category = "Interface",
  icon = "square-poll-vertical",
  description = "Cards to highlight a key value, with an icon and an animation.",
  functions = c("statiCard()", "updateStatiCard()"),
  doc = "stati-card",

  gallery_example(
    title = "Cards",
    value = FALSE,
    ui = function() {
      tagList(
        statiCard(value = 128, subtitle = "Users", icon = icon("users"), color = "#112446"),
        tags$br(),
        statiCard(
          value = "$123,456",
          subtitle = "Total spend",
          icon = icon("rocket"),
          left = TRUE,
          color = "white",
          background = "#2E8B57"
        )
      )
    }
  ),

  gallery_example(
    title = "Animated, updated from server",
    value = FALSE,
    ui = function() {
      tagList(
        statiCard(
          value = 93,
          subtitle = "Visits",
          icon = icon("eye"),
          color = "white",
          background = "#5E81AC",
          animate = TRUE,
          id = "stati_update"
        ),
        tags$br(),
        actionButton(inputId = "stati_update_btn", label = "New value")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$stati_update_btn, {
        updateStatiCard(id = "stati_update", value = sample.int(1000, 1))
      })
    }
  )
)




gallery_page(
  id = "verticalTabs",
  title = "Vertical tabs",
  category = "Interface",
  icon = "table-columns",
  description = "A tabset panel with tabs displayed vertically, which can be modified from the server.",
  functions = c("verticalTabsetPanel()", "verticalTabPanel()", "updateVerticalTabsetPanel()"),
  doc = "vertical-tab",

  gallery_example(
    title = "Default",
    wide = TRUE,
    ui = function() {
      verticalTabsetPanel(
        id = "vtabs_default",
        verticalTabPanel(
          title = "Home",
          icon = icon("house", class = "fa-2x"),
          box_height = "80px",
          tags$p("Content of the first tab")
        ),
        verticalTabPanel(
          title = "Map",
          icon = icon("map", class = "fa-2x"),
          box_height = "80px",
          tags$p("Content of the second tab")
        ),
        verticalTabPanel(
          title = "Rocket",
          icon = icon("rocket", class = "fa-2x"),
          box_height = "80px",
          tags$p("Content of the third tab")
        )
      )
    },
    value = "vtabs_default"
  ),

  gallery_example(
    title = "Menu on the right, update from server",
    wide = TRUE,
    ui = function() {
      tagList(
        verticalTabsetPanel(
          id = "vtabs_update",
          color = "#BF616A",
          menuSide = "right",
          verticalTabPanel(title = "First", box_height = "60px", "First tab"),
          verticalTabPanel(title = "Second", box_height = "60px", "Second tab"),
          verticalTabPanel(title = "Third", box_height = "60px", "Third tab")
        ),
        actionButton(inputId = "vtabs_update_btn", label = "Go to the third tab")
      )
    },
    value = "vtabs_update",
    server = function(input, output, session) {
      observeEvent(input$vtabs_update_btn, {
        updateVerticalTabsetPanel(
          session = session,
          inputId = "vtabs_update",
          selected = "Third"
        )
      })
    }
  )
)




gallery_page(
  id = "WinBox",
  title = "WinBox",
  category = "Interface",
  icon = "window-restore",
  description = "Floating windows that users can move, resize, maximize or minimize, created from the server.",
  functions = c("WinBox()", "wbOptions()", "wbControls()", "closeWinBox()"),
  doc = "WinBox",
  library = list(name = "WinBox", url = "https://nextapps-de.github.io/winbox/"),

  gallery_example(
    title = "Open a window",
    description = "Windows can contain inputs and outputs.",
    value = FALSE,
    ui = function() {
      tagList(
        html_dependency_winbox(),
        actionButton(inputId = "winbox_open", label = "Open a window", icon = icon("window-maximize")),
        actionButton(inputId = "winbox_close", label = "Close it")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$winbox_open, {
        WinBox(
          id = "winbox_window",
          title = "A WinBox window",
          ui = tagList(
            sliderInput(inputId = "winbox_n", label = "Number of points:", min = 10, max = 200, value = 50),
            plotOutput(outputId = "winbox_plot", height = "250px")
          ),
          options = wbOptions(width = 500, height = 420, x = "center", y = "center")
        )
      })
      output$winbox_plot <- renderPlot({
        req(input$winbox_n)
        plot(rnorm(input$winbox_n), pch = 19, col = "#112446")
      })
      observeEvent(input$winbox_close, {
        closeWinBox(id = "winbox_window")
      })
    }
  ),

  gallery_example(
    title = "Modal window, limited controls",
    value = FALSE,
    ui = function() {
      actionButton(inputId = "winbox_modal", label = "Open a modal window")
    },
    server = function(input, output, session) {
      observeEvent(input$winbox_modal, {
        WinBox(
          title = "Modal window",
          ui = tags$p("A modal window can't be moved, and blocks the rest of the page."),
          options = wbOptions(modal = TRUE, width = 400, height = 200),
          controls = wbControls(min = FALSE, max = FALSE, resize = FALSE)
        )
      })
    }
  )
)




gallery_page(
  id = "addSpinner",
  title = "addSpinner",
  category = "Interface",
  icon = "spinner",
  description = "Display a loading spinner while an output is being recalculated.",
  functions = c("addSpinner()"),
  doc = "addSpinner",

  gallery_example(
    title = "Spinner on a plot",
    value = FALSE,
    ui = function() {
      tagList(
        actionButton(inputId = "spinner_refresh", label = "Refresh plot", icon = icon("arrows-rotate")),
        addSpinner(
          plotOutput(outputId = "spinner_plot", height = "300px"),
          spin = "folding-cube",
          color = "#112446"
        )
      )
    },
    server = function(input, output, session) {
      output$spinner_plot <- renderPlot({
        input$spinner_refresh
        Sys.sleep(1.5)
        hist(rnorm(500), col = "#5E81AC", border = "white", main = NULL)
      })
    }
  )
)
