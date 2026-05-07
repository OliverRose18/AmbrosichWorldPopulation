#' CountryPopulation
#'
#' CountryPopulation takes a character string of a country name from the list
#' and returns a line graph of the country's population from 1950 to 2020.
#'
#' @param country is the given country name
#' @return The line graph of the population
#' @export

CountryPopulation <- function(country){
  if(!country %in% WorldPopulation$CountryName){
    stop("That's not a country or you spelled it worng. Go look at the list
         or something...")
  }
  else{
    GraphCountry <- WorldPopulation %>%
      filter(CountryName == country)
    result <- ggplot(GraphCountry, aes(Year, Population)) +
      labs(title = country) +
      geom_line(linewidth = 1)
    return(result)
  }
}
