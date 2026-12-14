
# Dates & time ------------------------------------------------------------


gallery_page(
  id = "airDatepicker",
  title = "airDatepickerInput",
  category = "Dates & time",
  icon = "calendar-days",
  description = "Select dates, ranges, months, years or date-times in a calendar, with many options and translations.",
  functions = c(
    "airDatepickerInput()", "airMonthpickerInput()", "airYearpickerInput()",
    "timepickerOptions()", "updateAirDateInput()"
  ),
  doc = "airDatepicker",
  library = list(name = "air-datepicker", url = "https://air-datepicker.com/"),

  gallery_example(
    title = "Default",
    ui = function() {
      airDatepickerInput(
        inputId = "air_default",
        label = "Select a date:",
        placeholder = "Click to open the calendar"
      )
    }
  ),

  gallery_example(
    title = "Range with buttons",
    ui = function() {
      airDatepickerInput(
        inputId = "air_range",
        label = "Select a range of dates:",
        range = TRUE,
        value = c(Sys.Date() - 7, Sys.Date()),
        clearButton = TRUE,
        todayButton = TRUE
      )
    }
  ),

  gallery_example(
    title = "Multiple dates, disabled days",
    description = "Week-ends can't be selected, and some dates are highlighted.",
    ui = function() {
      airDatepickerInput(
        inputId = "air_multiple",
        label = "Select several dates:",
        multiple = TRUE,
        disabledDaysOfWeek = c(0, 6),
        highlightedDates = Sys.Date() + c(2, 5, 9),
        firstDay = 1
      )
    }
  ),

  gallery_example(
    title = "Date & time",
    ui = function() {
      airDatepickerInput(
        inputId = "air_time",
        label = "Select date and time:",
        timepicker = TRUE,
        timepickerOpts = timepickerOptions(
          minutesStep = 15,
          minHours = 8,
          maxHours = 19
        ),
        value = Sys.time()
      )
    }
  ),

  gallery_example(
    title = "Months and years",
    ui = function() {
      tagList(
        airMonthpickerInput(
          inputId = "air_month",
          label = "Select a month:"
        ),
        airYearpickerInput(
          inputId = "air_year",
          label = "Select a year:"
        )
      )
    },
    value = c("air_month", "air_year")
  ),

  gallery_example(
    title = "Inline, in French",
    ui = function() {
      airDatepickerInput(
        inputId = "air_inline",
        label = "Choisissez une date :",
        inline = TRUE,
        language = "fr",
        dateFormat = "dd/MM/yyyy"
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    description = "Change the value, the minimal date, or show the calendar.",
    ui = function() {
      tagList(
        airDatepickerInput(
          inputId = "air_update",
          label = "Date:"
        ),
        actionButton(inputId = "air_update_today", label = "Today"),
        actionButton(inputId = "air_update_min", label = "No past dates"),
        actionButton(inputId = "air_update_show", label = "Open calendar")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$air_update_today, {
        updateAirDateInput(
          session = session,
          inputId = "air_update",
          value = Sys.Date()
        )
      })
      observeEvent(input$air_update_min, {
        updateAirDateInput(
          session = session,
          inputId = "air_update",
          options = list(minDate = Sys.Date())
        )
      })
      observeEvent(input$air_update_show, {
        updateAirDateInput(
          session = session,
          inputId = "air_update",
          show = TRUE
        )
      })
    }
  )
)




gallery_page(
  id = "calendarPro",
  title = "calendarProInput",
  category = "Dates & time",
  icon = "calendar-check",
  description = "A modern date picker: single dates, ranges, several months displayed, time selection, months and years.",
  functions = c("calendarProInput()", "updateCalendarPro()"),
  doc = "calendarProInput",
  library = list(name = "vanilla-calendar-pro", url = "https://vanilla-calendar.pro/"),

  gallery_example(
    title = "Default",
    ui = function() {
      calendarProInput(
        inputId = "calpro_default",
        label = "Select a date:",
        placeholder = "Select a date",
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Range on two months",
    ui = function() {
      calendarProInput(
        inputId = "calpro_range",
        label = "Select a range:",
        mode = "multiple-ranged",
        type = "multiple",
        displayMonthsCount = 2,
        placeholder = "Select a range",
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Date & time",
    ui = function() {
      calendarProInput(
        inputId = "calpro_time",
        label = "Select date and time:",
        selectionTimeMode = 24,
        format = "%Y/%m/%d %H:%M",
        placeholder = "Select date and time",
        width = "100%"
      )
    }
  ),

  gallery_example(
    title = "Months and years",
    ui = function() {
      tagList(
        calendarProInput(
          inputId = "calpro_month",
          label = "Select a month:",
          type = "month",
          format = "%B %Y",
          placeholder = "Select a month",
          width = "100%"
        ),
        calendarProInput(
          inputId = "calpro_year",
          label = "Select a year:",
          type = "year",
          format = "%Y",
          placeholder = "Select a year",
          width = "100%"
        )
      )
    },
    value = c("calpro_month", "calpro_year")
  ),

  gallery_example(
    title = "Inline, with week numbers and disabled week-ends",
    ui = function() {
      calendarProInput(
        inputId = "calpro_inline",
        label = "Select a date:",
        inputMode = FALSE,
        enableWeekNumbers = TRUE,
        disableWeekdays = c(0, 6),
        firstWeekday = 1
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        calendarProInput(
          inputId = "calpro_update",
          label = "Select a date:",
          placeholder = "Select a date",
          width = "100%"
        ),
        actionButton(inputId = "calpro_update_today", label = "Today"),
        actionButton(inputId = "calpro_update_week", label = "Next 7 days"),
        actionButton(inputId = "calpro_update_single", label = "Single date")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$calpro_update_today, {
        updateCalendarPro(inputId = "calpro_update", value = Sys.Date())
      })
      observeEvent(input$calpro_update_week, {
        updateCalendarPro(
          inputId = "calpro_update",
          mode = "multiple-ranged",
          value = Sys.Date() + 0:6
        )
      })
      observeEvent(input$calpro_update_single, {
        updateCalendarPro(
          inputId = "calpro_update",
          mode = "single",
          value = Sys.Date()
        )
      })
    }
  )
)




gallery_page(
  id = "timeInput",
  title = "timeInput",
  category = "Dates & time",
  icon = "clock",
  description = "Select a time with the browser's native time input.",
  functions = c("timeInput()", "updateTimeInput()"),
  doc = "time-input",

  gallery_example(
    title = "Default",
    ui = function() {
      timeInput(
        inputId = "time_default",
        label = "Time:"
      )
    }
  ),

  gallery_example(
    title = "Minimum, maximum and step",
    description = "Opening hours, by 15 minutes (900 seconds).",
    ui = function() {
      timeInput(
        inputId = "time_step",
        label = "Appointment:",
        value = "09:00",
        min = "08:00",
        max = "18:00",
        step = 900
      )
    }
  ),

  gallery_example(
    title = "Update from server",
    ui = function() {
      tagList(
        timeInput(
          inputId = "time_update",
          label = "Time:"
        ),
        actionButton(inputId = "time_update_now", label = "Now"),
        actionButton(inputId = "time_update_noon", label = "Noon")
      )
    },
    server = function(input, output, session) {
      observeEvent(input$time_update_now, {
        updateTimeInput(
          inputId = "time_update",
          value = format(Sys.time(), "%H:%M")
        )
      })
      observeEvent(input$time_update_noon, {
        updateTimeInput(
          inputId = "time_update",
          value = "12:00"
        )
      })
    }
  )
)
