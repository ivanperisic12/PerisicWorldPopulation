test_that("CountryPopulation checks country names", {

  expect_error(CountryPopulation("Not A Real Country"))

  expect_true("Brazil" %in% WorldPopulation$`Country Name`)

})
