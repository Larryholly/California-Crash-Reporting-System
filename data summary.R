library(tidyverse)

crashed_prob_fix %>% 
  summarise(across(everything(), ~ sum(is.na(.))))


crashed_prob_fix %>% 
  summarise(across(everything(), ~ mean(is.na(.)))) %>% 
  pivot_longer(everything(),
               names_to = "column",
               values_to = "missing_count") %>% 
  arrange(desc(missing_count)) %>% 
  print(n=90)


parties_fix %>% 
  summarise(across(everything(), ~ sum(is.na(.))))

parties_fix %>% 
  summarise(across(everything(), ~ mean(is.na(.)))) %>% 
  pivot_longer(everything(),
               names_to = "column",
               values_to = "missing_count") %>% 
  arrange(desc(missing_count)) %>% 
  print(n=90)



passenger_fix %>% 
  summarise(across(everything(), ~ sum(is.na(.))))

passenger_fix %>% 
  summarise(across(everything(), ~ mean(is.na(.)))) %>% 
  pivot_longer(everything(),
               names_to = "column",
               values_to = "missing_count") %>% 
  arrange(desc(missing_count)) %>% 
  print(n=90)
