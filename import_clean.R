library(readr)
library(dplyr)
library(sf)
library(ggplot2)
library(tigris)
library(janitor)
library(stringr)

crashet <- readr:: read_csv("crashes.csv")
problems(crashet)
#Parsing issue: logical values were expected

problems(crashet) %>% 
  dplyr::distinct(col) %>% 
  dplyr::mutate(c_problems= names(crashet)[col])

crashes_data <- crashet %>% 
  mutate(MilepostUnitOfMeasure= as.character(MilepostUnitOfMeasure))

class(crashes_data$MilepostUnitOfMeasure)

parties <- readr:: read_csv("parties.csv")
problems(parties)
#48 ,50

 parties <- parties %>%
  mutate(
    IsDREConducted_raw = IsDREConducted,
    IsDREConducted = case_when(
      IsDREConducted %in% c("1","T","TRUE","true","Y","YES","Yes") ~ TRUE,
      IsDREConducted %in% c("0","F","FALSE","false","N","NO","No") ~ FALSE,
      TRUE ~ NA
    )
  )
   parties_data <- parties %>% dplyr::select(1:48)
   
      passengers <- readr:: read_csv("passengers.csv")
   
   passenger_data <- passengers %>% 
     mutate(CollisionId = as.character("CollisionId"),
            InjuredWitPassId= as.character("InjuredWitPassId"),
            PartyNumber= as.character("PartyNumber"))
   
   passenger_data %>% count(IsWitnessOnly)
   passenger_data %>% count(IsPassengerOnly)
   passenger_data %>% count(IsVOVCNotified)



crashes_data <- crashes_data %>% 
  clean_names()