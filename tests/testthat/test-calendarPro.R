
test_that("calendarProInput() works", {
  tag <- calendarProInput("cal", "Date:")
  expect_is(tag, "shiny.tag")
  expect_true(grepl("sw-calendar-pro-input", tag$attribs$class))
})

test_that("calendarProInput(): displayMonthsCount is checked when type = 'multiple'", {
  expect_error(calendarProInput("cal", "Date:", type = "multiple", displayMonthsCount = 1))
  expect_error(calendarProInput("cal", "Date:", type = "multiple", displayMonthsCount = 13))
  expect_is(calendarProInput("cal", "Date:", type = "multiple", displayMonthsCount = 2), "shiny.tag")
})

test_that("calendarProInput(): time selection without value does not fail", {
  expect_is(
    calendarProInput("cal", "Date:", selectionTimeMode = 24, selectedTime = "10:30"),
    "shiny.tag"
  )
})

test_that("calendarProInput(): range value is displayed with a separator", {
  tag <- calendarProInput(
    "cal", "Date:",
    mode = "multiple-ranged",
    value = as.Date(c("2025-01-01", "2025-01-10"))
  )
  html <- as.character(tag)
  expect_true(grepl("2025-01-01 — 2025-01-10", html, fixed = TRUE))
})
