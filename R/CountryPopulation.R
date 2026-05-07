#' A function that returns a graph of a country (given as a string)
#' that shows its population over time
#'  \describe
#'  {
#'    \item{country}{A string representing the name of a country.}
#'  }
#'  @export


CountryPopulation <- function(country)
{
  WorldPopulation2 <- WorldPopulation %>%
    filter(Country == country)
  ggplot(WorldPopulation2, aes(Year, Population)) +
    geom_point(aes(color=Country)) +
    theme(axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1))+
    labs(y="Population (in thousands)")
}
