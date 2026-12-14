
test_that("to_dayjs_fmt() works", {
  expect_identical(to_dayjs_fmt("%Y-%m-%d"), "YYYY-MM-DD")
  expect_identical(to_dayjs_fmt("%d/%m/%Y %R"), "DD/MM/YYYY HH:mm")
})

test_that("replace_class() keeps other classes", {
  tag <- htmltools::tags$div(class = "form-group shiny-input-container old")
  res <- replace_class(tag, "old", "new")
  expect_identical(res$attribs$class, "form-group shiny-input-container new")
})

test_that("airMonthpickerInput() / airYearpickerInput() have their own class", {
  month <- airMonthpickerInput("month")
  classes <- unlist(strsplit(month$attribs$class, " "))
  expect_true(all(c("form-group", "shiny-input-container", "sw-air-monthpicker-input") %in% classes))
  expect_false("sw-air-datepicker-input" %in% classes)
  year <- airYearpickerInput("year")
  classes <- unlist(strsplit(year$attribs$class, " "))
  expect_true("sw-air-yearpicker-input" %in% classes)
  expect_false("sw-air-datepicker-input" %in% classes)
})
