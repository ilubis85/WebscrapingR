test_that("scrape_url returns expected columns", {

  skip_on_cran()

  result <- scrape_url(
    url = "https://www.detik.com/sumut/berita/d-7830139/terkam-warga-hingga-tewas-harimau-di-riau-masuk-perangkap-bbksda",
    media = "Detik.com",
    title_selector = ".detail__title",
    date_selector = ".detail__date",
    text_selector = "p"
  )

  expect_s3_class(result, "tbl_df")

  expect_true(
    all(c(
      "media",
      "url",
      "title",
      "date",
      "text"
    ) %in% names(result))
  )

})
