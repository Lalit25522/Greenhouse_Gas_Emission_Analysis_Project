# To prevent scientific notations from happening in the Final visualisation
options(scipen = 999)

# Loading the library dplyr
library(dplyr)

# Loading the library ggplot2
library(ggplot2)

# Loading the library readr
library(readr)

# Loading the library tidyr
library(tidyr)

# Loading the library plotly
library(plotly)

# Loading the library patchwork
library(patchwork)

# Loading the dataset from the csv file using the read.csv function
# check.names is used to keep the spaces in the columns names
dataset <- read.csv("/Users/lalitsharma/Documents/data.csv", check.names=FALSE)

#Changing the character field to factor field using as.factor 
dataset$`Area Name` <- as.factor(dataset$`Area Name`)
#Changing the character field to factor field using as.factor  
dataset$`Second Tier Authority` <- as.factor(dataset$`Second Tier Authority`)
#Changing the character field to factor field using as.factor 
dataset$`Local Authority` <- as.factor(dataset$`Local Authority`)
#Changing the character field to factor field using as.factor 
dataset$`Local Authority Code` <- as.factor(dataset$`Local Authority Code`)
#Changing the integer field to date field using as.Date and by adding month and date to the year in order to convert it successfully 
dataset$`Calendar Year` <- as.Date(paste(as.character(dataset$`Calendar Year`), 01, 01), format = "%Y %m %d")

# Creating a new field called Region using the mutate using area name column 
# Reference: https://stackoverflow.com/questions/24459752/can-dplyr-package-be-used-for-conditional-mutating
dataset <- dataset %>% mutate(Region = case_when(
#The Region will be Wales in case area name is Wales
  `Area Name` == "Wales" ~ "Wales",
#The Region will be Scotland in case area name is Scotland
  `Area Name` == "Scotland" ~ "Scotland",
#The Region will be Northern Ireland in case area name is Northern Ireland
  `Area Name` == "Northern Ireland" ~ "Northern Ireland",
# In the case if the area name is none of the above then set the Region name to England
  TRUE ~ "England"
))

#Changing the newly created field to a factor
dataset$Region <- as.factor(dataset$Region)

#Creating a new dataset called dataset_region using the already existing dataset by grouping Calendar Year and Region 
dataset_region <- dataset %>% group_by(`Calendar Year`, Region) %>% 
#Summarise function will give us the sum of all the variable that are mentioned below by grouping it according to Calendar Year and Region
  summarise(`Industry Total` = sum(`Industry Total`, na.rm = TRUE) , `Commercial Total` = sum(`Commercial Total`, na.rm = TRUE), `Public Sector Total` = sum(`Public Sector Total`, na.rm = TRUE) , `Transport Total` = sum(`Transport Total`, na.rm = TRUE) , `Agriculture Total` = sum(`Agriculture Total`, na.rm = TRUE) , `Waste Total` = sum(`Waste Total`, na.rm = TRUE) , `Domestic Total` = sum(`Domestic Total`, na.rm = TRUE), `Grand Total` = sum(`Grand Total`, na.rm = TRUE), `Population ('000s mid-year estimate)` = sum(`Population ('000s mid-year estimate)`, na.rm = TRUE), `Area (km2)` = sum(`Area (km2)`, na.rm = TRUE))
summary(dataset_region)

#Creating a new dataset called dataset_region1 using the already existing dataset by grouping Area Name
dataset_region1 <- dataset %>% group_by(`Area Name`) %>% 
#Summarise function will give us the sum of all the variable that are mentioned below by grouping it according to area name
  summarise(`Industry Total` = sum(`Industry Total`, na.rm = TRUE) , `Commercial Total` = sum(`Commercial Total`, na.rm = TRUE), `Public Sector Total` = sum(`Public Sector Total`, na.rm = TRUE) , `Transport Total` = sum(`Transport Total`, na.rm = TRUE) , `Agriculture Total` = sum(`Agriculture Total`, na.rm = TRUE) , `Waste Total` = sum(`Waste Total`, na.rm = TRUE) , `Domestic Total` = sum(`Domestic Total`, na.rm = TRUE), `Grand Total` = sum(`Grand Total`, na.rm = TRUE), `Population ('000s mid-year estimate)` = sum(`Population ('000s mid-year estimate)`, na.rm = TRUE), `Area (km2)` = sum(`Area (km2)`, na.rm = TRUE)) %>%
#Pivot longer will convert columns into rows by merging all the columns mentioned below into 2 columns which are name and value 
  pivot_longer(c("Industry Total", "Commercial Total", "Public Sector Total", "Transport Total", "Agriculture Total", "Waste Total", "Domestic Total"))

#Creating a new dataset called dataset_year using the already existing dataset by grouping Calendar Year
dataset_year <- dataset %>% group_by(`Calendar Year`) %>% 
#Summarise function will give us the sum of all the variable that are mentioned below by grouping it according to Calendar Year 
  summarise(`Industry Total` = sum(`Industry Total`, na.rm = TRUE) , `Commercial Total` = sum(`Commercial Total`, na.rm = TRUE), `Public Sector Total` = sum(`Public Sector Total`, na.rm = TRUE) , `Transport Total` = sum(`Transport Total`, na.rm = TRUE) , `Agriculture Total` = sum(`Agriculture Total`, na.rm = TRUE) , `Waste Total` = sum(`Waste Total`, na.rm = TRUE) , `Domestic Total` = sum(`Domestic Total`, na.rm = TRUE), `Grand Total` = sum(`Grand Total`, na.rm = TRUE), `Population ('000s mid-year estimate)` = sum(`Population ('000s mid-year estimate)`, na.rm = TRUE), `Area (km2)` = sum(`Area (km2)`, na.rm = TRUE)) %>%
#Pivot longer will convert columns into rows by merging all the columns mentioned below into 2 columns which are name and value 
  pivot_longer(c("Industry Total", "Commercial Total", "Public Sector Total", "Transport Total", "Agriculture Total", "Waste Total", "Domestic Total"))

#Creating a plot1 using the dataset_year and by using Calendar Year on the x axis and value on the y axis value which is created using pivot longer and fill it using the names from pivot longer 
plot1 <- ggplot(dataset_year, aes(x= `Calendar Year`, y = value, fill = name,
                                  #customising the tooltip to make it better
                                   text = paste("Year:", format(`Calendar Year`, format = "%Y"), "\n",
                                                "Emission Amount:", value, "\n",
                                                "Source:", name, "\n"))) + 
  #Specifying the graph type
  geom_col() + 
  #Selecting a colour theme
  scale_fill_brewer(palette = "Dark2")+
  #Providing a title for the visualisation
  labs(title = "Green house gas emission by various industries in various years",
  #Providing the x axis title 
       x = "Year",
  #Providing the y axis title 
       y = "Greenhouse gas emission",
  #Providing the legend label 
       fill = "Various industries",
       text) 

#Creating plot2 using the dataset_region1 and by using Area Name on the x axis and value on the y axis value which is created using pivot longer and fill it using the names from pivot longer 
plot2 <- ggplot(dataset_region1, aes(x= `Area Name`, y = value, fill = name, 
                                     #customising the tooltip to make it better
                                     text = paste("All the emission amounts are total for years 2005 to 2022", "\n", 
                                                  "Region:", `Area Name`, "\n",
                                     "Emission Amount:", value, "\n",
                                     "Source:", name, "\n"))) +
  #Specifying the graph type
  geom_col() +
  #Providing a title for the visualisation
  labs(title = "Green house gas emission by various industries in various years",
  #Providing the x axis title 
       x = "Region Names",
  #Providing the y axis title  
       y = "Greenhouse gas emission Amount",
  #Providing the legend label 
       fill = "Various Sources",
       text) +
  #Selecting a colour theme
  scale_fill_brewer(palette = "Dark2") +
  # using the theme in order to make changes to the x axis elements by adding a tilt of 30 degrees
  theme(axis.text.x = element_text(angle = 30)) 
  

#Creating plot3 using the dataset_region 
plot3 <- ggplot(dataset_region) + 
#Creating geom_line using dataset_region and by using Calendar Year by formatting it just for year not month and date on x axis and Industry total on y axis and group them by Region
#Use the fill in order to create a legend called Industry Total for it so it can interact with other graphs in the final visualisation and customising the tooltip to make it better
  geom_line(aes(`Calendar Year`, `Industry Total`, group = Region, fill = "Industry Total", text = paste("Year:", format(`Calendar Year`, format = "%Y"), "\n",
                                                                                                       "Industry Total:", `Industry Total`, "\n",
                                                                                                       "Region:", Region, "\n")), colour= "#E7298A") +
  #Creating geom_line using dataset_region and by using Calendar Year by formatting it just for year not month and date on x axis and Domestic total on y axis and group them by Region
  #Use the fill in order to create a legend called Domestic Total for it so it can interact with other graphs in the final visualisation and customising the tooltip to make it better
  geom_line(aes(`Calendar Year`, `Domestic Total`, group = Region, fill = "Domestic Total", text = paste("Year:", format(`Calendar Year`, format = "%Y"), "\n",
                                                                                                         "Domestic Total:", `Domestic Total`, "\n",
                                                                                                         "Region:", Region, "\n")), colour ="#7570B3")  +
  #Creating geom_line using dataset_region and by using Calendar Year by formatting it just for year not month and date on x axis and Transport total on y axis and group them by Region
  #Use the fill in order to create a legend called Transport Total for it so it can interact with other graphs in the final visualisation and customising the tooltip to make it better
  geom_line(aes(`Calendar Year`, `Transport Total`, group = Region, fill = "Transport Total", text = paste("Year:", format(`Calendar Year`, format = "%Y"), "\n",
                                                                                                           "Transport Total:", `Transport Total`, "\n",
                                                                                                           "Region:", Region, "\n")), colour = "#E6AB02")+
  #Creating geom_line using dataset_region and by using Calendar Year by formatting it just for year not month and date on x axis and Agriculture total on y axis and group them by Region
  #Use the fill in order to create a legend called Agriculture Total for it so it can interact with other graphs in the final visualisation and customising the tooltip to make it better
  geom_line(aes(`Calendar Year`, `Agriculture Total`, group = Region, fill = "Agriculture Total", text = paste("Year:", format(`Calendar Year`, format = "%Y"), "\n",
                                                                                                               "Agriculture Total:", `Agriculture Total`, "\n",
                                                                                                               "Region:", Region, "\n")), colour = "#1B9E77") +
  #Creating geom_line using dataset_region and by using Calendar Year by formatting it just for year not month and date on x axis and Commercial total on y axis and group them by Region
  #Use the fill in order to create a legend called Commercial Total for it so it can interact with other graphs in the final visualisation and customising the tooltip to make it better
  geom_line(aes(`Calendar Year`, `Commercial Total`, group = Region, fill = "Commercial Total", text = paste("Year:", format(`Calendar Year`, format = "%Y"), "\n",
                                                                                                             "Commercial Total:", `Commercial Total`, "\n",
                                                                                                             "Region:", Region, "\n")), colour = "#D95F02") + 
  #Creating geom_line using dataset_region and by using Calendar Year by formatting it just for year not month and date on x axis and Public Sector total on y axis and group them by Region
  #Use the fill in order to create a legend called Public Sector Total for it so it can interact with other graphs in the final visualisation and customising the tooltip to make it better
  geom_line(aes(`Calendar Year`, `Public Sector Total`, group = Region, fill = "Public Sector Total", text = paste("Year:", format(`Calendar Year`, format = "%Y"), "\n",
                                                                                                                   "Public Sector Total:", `Public Sector Total`, "\n",
                                                                                                                   "Region:", Region, "\n")), colour = "#66A61E") +
  #Creating geom_line using dataset_region and by using Calendar Year by formatting it just for year not month and date on x axis and Waste total on y axis and group them by Region
  #Use the fill in order to create a legend called Waste Total for it so it can interact with other graphs in the final visualisation and customising the tooltip to make it better
  geom_line(aes(`Calendar Year`, `Waste Total`, group = Region, fill = "Waste Total", text = paste("Year:", format(`Calendar Year`, format = "%Y"), "\n",
                                                                                                   "Waste Total:", `Waste Total`, "\n",
                                                                                                   "Region:", Region, "\n")), colour = "#A6761D")+
  #Using facet_wrap in order to create 4 regions with all the total emissions from different sources 
  # using the free_y to free the y axis scales to the individual facet
  facet_wrap(vars(Region), nrow = 2, ncol = 2, scales = 'free_y')

#Creating plot4 using dataset_region use the fill in order to create a legend called Industry Total
plot4 <- ggplot(dataset_region, aes(fill = 'Industry Total')) + 
#Creating a geom_line with Calendar year on x axis and Industry Total on y axis and group it by Region and give it a colour
  geom_line(aes(`Calendar Year`,`Industry Total`, group = Region), colour= "#E7298A")

#Creating plot5 using dataset_region use the fill in order to create a legend called Domestic Total
plot5 <- ggplot(dataset_region, aes(fill = 'Domestic Total')) + 
#creating a geom_line with Calendar year on x axis and Domestic Total on y axis and group it by Region and give it a colour
  geom_line(aes(`Calendar Year`, `Domestic Total`, group = Region), colour = "#7570B3") 

#Creating plot6 using dataset_region use the fill in order to create a legend called Transport Total
plot6 <- ggplot(dataset_region, aes(fill = 'Transport Total')) + 
#Creating a geom_line with Calendar year on x axis and Transport Total on y axis and group it by Region and give it a colour
  geom_line(aes(`Calendar Year`, `Transport Total`, group = Region), colour = "#E6AB02")

#Creating plot7 using dataset_region use the fill in order to create a legend called Agriculture Total
plot7 <- ggplot(dataset_region, aes(fill = 'Agriculture Total')) + 
#Creating a geom_line with Calendar year on x axis and Agriculture Total on y axis and group it by Region and give it a colour
  geom_line(aes(`Calendar Year`, `Agriculture Total`, group = Region), colour = "#1B9E77")

#Creating plot8 using dataset_region use the fill in order to create a legend called Commercial Total
plot8 <- ggplot(dataset_region, aes(fill = 'Commercial Total')) + 
#Creating a geom_line with Calendar year on x axis and Commercial Total on y axis and group it by Region and give it a colour
  geom_line(aes(`Calendar Year`, `Commercial Total`, group = Region), colour = "#D95F02")

#Creating plot9 using dataset_region use the fill in order to create a legend called Public Sector Total
plot9 <- ggplot(dataset_region, aes(fill = 'Public Sector Total')) + 
#Creating a geom_line with Calendar year on x axis and Public Sector Total on y axis and group it by Region and give it a colour
  geom_line(aes(`Calendar Year`, `Public Sector Total`, group = Region), colour = "#66A61E")

#Creating plot10 using dataset_region use the fill in order to create a legend called Waste Total
plot10 <- ggplot(dataset_region, aes(fill = 'Waste Total')) + 
#Creating a geom_line with Calendar year on x axis and Waste Total on y axis and group it by Region and give it a colour
  geom_line(aes(`Calendar Year`, `Waste Total`, group = Region), colour = "#A6761D")

#Creating plot11 using dataset_region use the fill in order to create a legend called Grand Total
plot11 <- ggplot(dataset_region, aes(fill = 'Grand Total')) + 
#Creating a geom_line with Calendar year on x axis and Grand Total on y axis and group it by Region and give it a colour
  geom_line(aes(`Calendar Year`, `Grand Total`, group = Region), colour = "#666666")

#Creating one graph using the patchwork
(plot4+plot5) / (plot6+plot7) / (plot8+plot9) / (plot10+plot11)

#Creating a ggplot using dataset
ggplot(dataset) + 
#Creating geom_col with x axis being Calendar Year and y axis being Population and using Regions for fill for legends
  geom_col(aes(x = `Calendar Year`, y = `Population ('000s mid-year estimate)`, fill = Region)) +
  #Providing a title for the visualisation
  labs(title = "Population of Various regions in UK",
       #Providing the x axis title 
       x = "Year",
       #Providing the y axis title 
       y = "Population",
       #Providing the legend label 
       fill = "Various Regions In UK") 

#Creating plotly1 by providing plot1 to ggplotly to convert it into a interactive visualisation and use tooltip to show the text
plotly1 <- ggplotly(plot1, tooltip = c("text"))
#Creating plotly2 by providing plot2 to ggplotly to convert it into a interactive visualisation and use tooltip to show the text
plotly2 <- ggplotly(plot2, tooltip = c("text"))
#Creating plotly3 by providing plot3 to ggplotly to convert it into a interactive visualisation and use tooltip to show the text
plotly3 <- ggplotly(plot3, tooltip = c("text"))

#Creating a subplot1 to combine plotly1 and plotly2 in 1 row
subplot1 <- subplot(plotly1,plotly2, nrows = 1) %>% layout(title = "Emissions by various sources over the years and Emission total by various sources for various areas for all the years combined")
#Creating the subplot2 to combine plotly3 with subplot1 in 2 rows and use height to adjust height of all the graphs
#Use Traces to only show one of each kind of legend instead of multiple similar ones and use layout to give title
subplot2 <- subplot(plotly3, subplot1, nrows = 2, heights=c(0.47,0.47))  %>% style(showlegend = FALSE, traces = c(1:35)) %>% layout(title = "Greenhouse Gas Emission in UK by different Sources From 2005 to 2022")
#Show the subplot2
subplot2

#Saving the final visualisation
htmlwidgets::saveWidget(subplot2, "/Users/lalitsharma/Documents/visualisation_2.html")

