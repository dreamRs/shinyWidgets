
context("dropdownButton")


test_that("Default", {

  tagdropBtn <- dropdownButton(
    "Your contents goes here ! You can pass several elements",
    circle = TRUE, status = "danger", icon = shiny::icon("gear"), width = "300px",
    tooltip = tooltipOptions(title = "Click to see inputs !")
  )

  expect_identical(tagdropBtn$attribs$class, "dropdown")
})


test_that("InputId", {

  tagdropBtn <- dropdownButton(
    "Your contents goes here ! You can pass several elements", inputId = "MYID",
    circle = FALSE, status = "danger", icon = shiny::icon("gear"), width = "300px"
  )

  expect_identical(tagdropBtn$attribs$id, "MYID_state")
  expect_identical(tagdropBtn$children[[1]]$attribs$id, "MYID")
})


test_that("Tooltip scripts", {

  tooltip <- tooltipOptions(title = "It's a 'title'", placement = "top")

  # Bootstrap 5: no global variable, options passed explicitly
  bs5 <- as.character(shinyWidgets:::dropdown_tooltip_bs5("btn", tooltip, trigger = "hover"))
  expect_true(grepl("bootstrap.Tooltip.getOrCreateInstance", bs5, fixed = TRUE))
  expect_false(grepl("const el", bs5, fixed = TRUE))
  expect_true(grepl('"placement":"top"', bs5, fixed = TRUE))
  expect_true(grepl('"trigger":"hover"', bs5, fixed = TRUE))
  expect_true(grepl("It's a 'title'", bs5, fixed = TRUE))

  # Bootstrap 3: jQuery plugin
  bs3 <- as.character(shinyWidgets:::dropdown_tooltip_bs3("btn", tooltip))
  expect_true(grepl("$('#btn').tooltip(", bs3, fixed = TRUE))
  expect_true(grepl('"html":false', bs3, fixed = TRUE))
})
