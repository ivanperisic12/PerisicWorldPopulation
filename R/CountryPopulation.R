#' Graph population for one country
#'
#' This function uses the WorldPopulation data set and creates a graph
#' of population from 1950 to 2020 for one selected country.
#'
#' @param country A character string giving the country name.
#' @return A ggplot graph of population against year.
#' @examples
#' CountryPopulation("Brazil")
#' @import tidyverse
#' @export
CountryPopulation <- function(country){

  if( !(country %in% WorldPopulation$`Country Name`) ){
    stop("Country name is not in WorldPopulation.")
  }

  WorldPopulation %>%
    filter(`Country Name` == country) %>%
    pivot_longer(
      cols = `1950`:`2020`,
      names_to = "Year",
      values_to = "Population"
    ) %>%
    mutate(Year = as.numeric(Year)) %>%
    ggplot(aes(x = Year, y = Population)) +
    geom_line() +
    labs(
      x = "Year",
      y = "Population (thousands)",
      title = country
    ) +
    theme_bw()
}
