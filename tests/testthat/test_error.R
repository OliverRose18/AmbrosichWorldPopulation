# Checks to see if we get the error message.

test_that('Checking for errors', {
  expect_error(CountryPopulation("da us"))
})
