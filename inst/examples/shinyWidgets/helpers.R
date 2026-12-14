
#  ------------------------------------------------------------------------
#
# Title : shinyWidgets Gallery - helpers
#    By : Victor
#
#  Pages are declared with gallery_page() and examples with gallery_example().
#  Each example's UI (and server) is written once as a function: the gallery
#  runs it and displays its source code (files must be sourced with
#  keep.source = TRUE, see app.R).
#
#  ------------------------------------------------------------------------


# Registry ----------------------------------------------------------------

gallery_registry <- new.env()
gallery_registry$pages <- list()
gallery_registry$sessions <- 0

gallery_categories <- c(
  "Choices",
  "Selects",
  "Dates & time",
  "Sliders & numbers",
  "Text",
  "Colors",
  "Buttons",
  "Interface"
)



# Declare pages & examples ------------------------------------------------

#' An example in a gallery page
#'
#' @param title Title of the example.
#' @param ui A function without arguments returning the UI of the example.
#' @param server Optional, a `function(input, output, session)`.
#' @param description Optional text displayed above the example.
#' @param value Input ids for which to display the value, by default the first
#'  `inputId = "..."` found in the UI code, use `FALSE` to display nothing.
#' @param wide Use the full width of the page.
gallery_example <- function(title,
                            ui,
                            server = NULL,
                            description = NULL,
                            value = NULL,
                            wide = FALSE) {
  stopifnot(is.function(ui))
  ui_code <- function_code(ui)
  server_code <- if (is.function(server)) function_code(server)
  if (is.null(value)) {
    value <- find_input_ids(ui_code)[1]
    value <- value[!is.na(value)]
  } else if (isFALSE(value)) {
    value <- character(0)
  }
  structure(
    list(
      title = title,
      ui = ui,
      server = server,
      description = description,
      value = value,
      wide = isTRUE(wide),
      ui_code = ui_code,
      server_code = server_code
    ),
    class = "gallery_example"
  )
}

#' A page of the gallery
#'
#' @param id Page id, used to navigate.
#' @param title Page title.
#' @param category One of `gallery_categories`.
#' @param icon Name of a Font Awesome icon.
#' @param description One sentence presenting the widget(s).
#' @param functions Functions demonstrated in the page.
#' @param doc Name of the reference page on the package website.
#' @param library Optional library used: `list(name = , url = )`, add
#'  `type = "css"` for a CSS-only library (default is JavaScript).
#' @param ... Examples created with `gallery_example()`.
gallery_page <- function(id,
                         title,
                         category,
                         icon,
                         description,
                         functions,
                         ...,
                         doc = NULL,
                         library = NULL) {
  # `...` must come before `doc` and `library`: otherwise the first example
  # (an unnamed argument) would be matched to the first of these not provided
  category <- match.arg(category, gallery_categories)
  examples <- list(...)
  stopifnot(all(vapply(examples, inherits, logical(1), what = "gallery_example")))
  if (!is.null(library))
    stopifnot(is.list(library), is.character(library$name), is.character(library$url))
  if (!is.null(gallery_registry$pages[[id]]))
    warning("Gallery: page '", id, "' is defined twice", call. = FALSE)
  gallery_registry$pages[[id]] <- list(
    id = id,
    title = title,
    category = category,
    icon = icon,
    description = description,
    functions = functions,
    doc = doc,
    library = library,
    examples = examples
  )
  invisible(id)
}

gallery_pages <- function(category = NULL) {
  pages <- gallery_registry$pages
  if (!is.null(category)) {
    pages <- Filter(function(p) identical(p$category, category), pages)
  }
  pages
}



# Source code of examples -------------------------------------------------

# Source code of a function as written in the file, without the
# `function(...)` header and the outer braces, de-indented.
function_code <- function(fun) {
  srcref <- attr(fun, "srcref")
  if (is.null(srcref)) {
    lines <- deparse(body(fun), width.cutoff = 80)
  } else {
    lines <- as.character(srcref)
  }
  code <- paste(lines, collapse = "\n")
  code <- sub("^function\\s*\\([^)]*\\)\\s*", "", code)
  if (startsWith(code, "{")) {
    code <- sub("^\\{[ \t]*\n?", "", code)
    code <- sub("\n?[ \t]*\\}\\s*$", "", code)
  }
  lines <- strsplit(code, "\n", fixed = TRUE)[[1]]
  dedent(lines)
}

dedent <- function(lines) {
  if (length(lines) < 1)
    return("")
  indent <- nchar(lines) - nchar(sub("^ +", "", lines))
  non_empty <- nzchar(trimws(lines))
  # first line can start right after "function()", without indentation:
  # it does not count to compute the common indentation
  check <- non_empty
  if (length(lines) > 1 && indent[1] == 0)
    check[1] <- FALSE
  if (!any(check))
    return(paste(lines, collapse = "\n"))
  n <- min(indent[check])
  lines[check] <- substring(lines[check], n + 1)
  lines[!non_empty] <- ""
  paste(lines, collapse = "\n")
}

find_input_ids <- function(code) {
  m <- regmatches(code, gregexpr("inputId\\s*=\\s*\"[^\"]+\"", code))[[1]]
  unique(sub("^inputId\\s*=\\s*\"([^\"]+)\"$", "\\1", m))
}



# UI ----------------------------------------------------------------------

value_output_id <- function(id) {
  paste0("gallery_value_", id)
}

example_ui <- function(example) {
  code <- example$ui_code
  if (!is.null(example$server_code)) {
    code <- paste(
      "# UI",
      code,
      "",
      "# Server",
      example$server_code,
      sep = "\n"
    )
  }
  tags$div(
    class = "card gallery-example",
    class = if (example$wide) "gallery-example-wide",
    tags$div(
      class = "card-header gallery-example-header",
      tags$span(example$title),
      if (!is.null(example$server)) {
        tags$span(class = "badge text-bg-light border", "server-side")
      }
    ),
    tags$div(
      class = "card-body",
      if (!is.null(example$description)) {
        tags$p(class = "text-body-secondary small", example$description)
      },
      tags$div(class = "gallery-demo", example$ui()),
      if (length(example$value) > 0) {
        tags$div(
          class = "gallery-value",
          lapply(example$value, function(id) {
            tagList(
              tags$div(class = "gallery-value-label", sprintf("input$%s", id)),
              verbatimTextOutput(outputId = value_output_id(id))
            )
          })
        )
      }
    ),
    tags$details(
      class = "gallery-code",
      tags$summary(icon("code"), "Code"),
      tags$div(
        class = "gallery-code-container",
        tags$button(
          type = "button",
          class = "btn btn-sm btn-light gallery-copy",
          title = "Copy code",
          icon("copy")
        ),
        # no whitespace inside <pre>: it would be displayed before the code
        tags$pre(
          .noWS = "inside",
          tags$code(class = "language-r", .noWS = "inside", code)
        )
      )
    )
  )
}

doc_url <- function(doc) {
  sprintf("https://dreamrs.github.io/shinyWidgets/reference/%s.html", doc)
}

page_ui <- function(page) {
  tags$div(
    class = "gallery-page container-xxl",
    tags$div(
      class = "gallery-page-header",
      tags$h1(icon(page$icon), page$title),
      tags$p(class = "lead", page$description),
      tags$div(
        class = "gallery-page-links",
        lapply(page$functions, function(f) tags$code(class = "gallery-fun", f)),
        if (!is.null(page$doc)) {
          tags$a(
            class = "btn btn-sm btn-outline-primary",
            href = doc_url(page$doc),
            target = "_blank",
            icon("book"), "Documentation"
          )
        },
        if (!is.null(page$library)) {
          tags$a(
            class = "btn btn-sm btn-outline-secondary",
            href = page$library$url,
            target = "_blank",
            # CSS-only libraries get a CSS icon instead of the JS one
            if (identical(page$library$type, "css")) icon("css3-alt") else icon("js"),
            page$library$name
          )
        }
      )
    ),
    tags$div(
      class = "gallery-grid",
      lapply(page$examples, example_ui)
    )
  )
}

home_ui <- function() {
  tags$div(
    class = "gallery-page container-xxl",
    tags$div(
      class = "gallery-hero",
      tags$h1("shinyWidgets gallery"),
      tags$p(
        class = "lead",
        "Custom inputs and UI components for Shiny applications.",
        "Each example shows the value sent to the server and the code to reproduce it."
      ),
      tags$input(
        type = "search",
        class = "form-control form-control-lg gallery-search",
        placeholder = "Search a widget or a function, e.g. picker, date, update...",
        `aria-label` = "Search a widget"
      )
    ),
    lapply(
      X = gallery_categories,
      FUN = function(category) {
        pages <- gallery_pages(category)
        if (length(pages) < 1)
          return(NULL)
        tags$section(
          class = "gallery-home-section",
          tags$h2(category),
          tags$div(
            class = "gallery-home-grid",
            lapply(pages, function(page) {
              tags$a(
                href = "#",
                class = "card gallery-home-card",
                `data-gallery-page` = page$id,
                `data-gallery-search` = tolower(paste(
                  page$title, page$description, category,
                  paste(page$functions, collapse = " ")
                )),
                tags$div(
                  class = "card-body",
                  tags$h3(icon(page$icon), page$title),
                  tags$p(page$description),
                  tags$div(
                    class = "gallery-home-funs",
                    lapply(page$functions, tags$code)
                  )
                )
              )
            })
          )
        )
      }
    )
  )
}

gallery_ui <- function() {
  menus <- lapply(
    X = gallery_categories,
    FUN = function(category) {
      pages <- gallery_pages(category)
      if (length(pages) < 1)
        return(NULL)
      do.call(
        bslib::nav_menu,
        c(
          list(title = category),
          unname(lapply(pages, function(page) {
            bslib::nav_panel(
              title = page$title,
              value = page$id,
              icon = icon(page$icon),
              page_ui(page)
            )
          }))
        )
      )
    }
  )
  menus <- Filter(Negate(is.null), menus)
  do.call(
    bslib::page_navbar,
    c(
      list(
        id = "gallery_nav",
        title = tags$span(
          class = "gallery-brand",
          icon("shapes"),
          "shinyWidgets",
          tags$small("gallery")
        ),
        window_title = "shinyWidgets gallery",
        theme = gallery_theme(),
        fillable = FALSE,
        navbar_options = bslib::navbar_options(bg = "#112446", theme = "dark"),
        header = tags$head(
          tags$link(rel = "stylesheet", href = "gallery.css"),
          tags$script(src = "gallery.js")
        ),
        bslib::nav_panel(
          title = "Home",
          value = "home",
          icon = icon("house"),
          home_ui()
        )
      ),
      unname(menus),
      list(
        bslib::nav_spacer(),
        bslib::nav_item(
          tags$a(
            href = "https://dreamrs.github.io/shinyWidgets/",
            target = "_blank",
            icon("book"), "Docs"
          )
        ),
        bslib::nav_item(
          tags$a(
            href = "https://github.com/dreamRs/shinyWidgets",
            target = "_blank",
            icon("github"), "GitHub"
          )
        ),
        bslib::nav_item(
          tags$span(
            class = "badge text-bg-light",
            paste0("v", utils::packageVersion("shinyWidgets"))
          )
        )
      )
    )
  )
}

gallery_theme <- function() {
  bslib::bs_theme(
    version = 5,
    preset = "bootstrap",
    primary = "#112446",
    secondary = "#4C566A",
    danger = "#BF616A",
    success = "#2E8B57",
    "border-radius" = "0.5rem"
  )
}



# Server ------------------------------------------------------------------

gallery_server <- function(input, output, session) {

  for (page in gallery_pages()) {
    for (example in page$examples) {
      if (is.function(example$server)) {
        example$server(input, output, session)
      }
      for (id in example$value) {
        local({
          id_ <- id
          output[[value_output_id(id_)]] <- renderPrint({
            value <- input[[id_]]
            # action buttons: print the number of clicks without the class attribute
            if (inherits(value, "shinyActionButtonValue"))
              value <- as.integer(value)
            value
          })
        })
      }
    }
  }

  # navigation from the home page
  observeEvent(input$gallery_goto, {
    bslib::nav_select(id = "gallery_nav", selected = input$gallery_goto)
  })

  # when launched with shinyWidgetsGallery(), stop the app when the browser is closed:
  # wait a few seconds so that a page reload (or another open tab) keeps the app running
  if (interactive()) {
    gallery_registry$sessions <- gallery_registry$sessions + 1
    session$onSessionEnded(function() {
      gallery_registry$sessions <- gallery_registry$sessions - 1
      later::later(function() {
        if (gallery_registry$sessions < 1)
          shiny::stopApp()
      }, delay = 5)
    })
  }
}



# Checks ------------------------------------------------------------------

# Input ids must be unique across the whole gallery
check_gallery_ids <- function() {
  ids <- unlist(lapply(gallery_pages(), function(page) {
    lapply(page$examples, function(example) {
      find_input_ids(paste(example$ui_code, example$server_code))
    })
  }))
  dups <- unique(ids[duplicated(ids)])
  if (length(dups) > 0) {
    warning(
      "Gallery: duplicated inputId(s): ", paste(dups, collapse = ", "),
      call. = FALSE
    )
  }
  invisible(dups)
}
