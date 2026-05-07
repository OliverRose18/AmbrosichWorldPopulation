# Checks to see if given country is in list.

test_that('Checking for country', {
  expect_true("Brazil" %in% WorldPopulation$CountryName)
})
