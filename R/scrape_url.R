#' Scrape an Article from a Web Page
#'
#' Extracts the title, publication date, and article text from a web page
#' using CSS selectors.
#'
#' @param url Character string. URL of the web page to scrape.
#' @param media Character string. Name of the media or website.
#' @param title_selector Character string. CSS selector for the article title.
#' @param date_selector Character string. CSS selector for the publication
#'   date. Defaults to `NULL`.
#' @param text_selector Character string. CSS selector for the article text.
#'
#' @return A tibble containing the media name, URL, title, date, and article
#'   text.
#'
#' @details
#' The function retrieves the HTML content of a web page using `httr2` and
#' extracts article information using `rvest`. CSS selectors can be obtained
#' using browser developer tools or SelectorGadget.
#'
#' @examples
#' \dontrun{
#' scrape_url(
#'   url = "https://example.com/article",
#'   media = "Example",
#'   title_selector = "h1",
#'   date_selector = "time",
#'   text_selector = ".article-body p"
#' )
#' }
#'
#' @export
scrape_url <- function(
    url,
    media,
    title_selector,
    date_selector = NULL,
    text_selector
) {

  # Request webpage
  response <- httr2::request(url) |>
    httr2::req_user_agent(
      "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120.0.0.0 Safari/537.36"
    ) |>
    httr2::req_perform()

  # Check HTTP status
  status <- httr2::resp_status(response)

  if (status < 200 || status >= 300) {
    stop("HTTP status: ", status)
  }

  # Retrieve response body
  body <- httr2::resp_body_raw(response)

  if (length(body) == 0) {
    stop("Response body kosong.")
  }

  # Read HTML
  page <- rvest::read_html(body)

  # Extract title
  title <- page |>
    rvest::html_element(title_selector) |>
    rvest::html_text2()

  # Extract date
  date <- if (!is.null(date_selector)) {

    page |>
      rvest::html_element(date_selector) |>
      rvest::html_text2()

  } else {

    NA_character_

  }

  # Extract article text
  text <- page |>
    rvest::html_elements(text_selector) |>
    rvest::html_text2() |>
    paste(collapse = " ")

  # Return result
  tibble::tibble(
    media = media,
    url = url,
    title = title,
    date = date,
    text = text
  )
}
