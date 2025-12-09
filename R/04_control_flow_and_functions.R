# numbers from 1 to 10
for (i in 1:10) {
  print(i)
}

# sum of the numbers from 1 to 100
sum <- 0

for (i in 1:100) {
  sum <- sum + i
}

sum

# even numbers from a vector
numbers <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)

for (num in numbers) {
  if (num %% 2 == 0) {
    print(num)
  }
}

# next and break
for (i in 1:20) {
  # omitting numbers divisible by 3
  if (i %% 3 == 0) {
    next
  }
  
  # loop break at 15
  if (i == 15) {
    break
  }
  
  print(i)
}

# function, which takes a numerical vector as an argument and returns its average
calc_avg <- function(x) {
  # we assume that x is a numerical vector
  mean(x)
}

vec_ex <- c(1, 2, 3, 4, 5)
calc_avg(vec_ex)

# BMI calculator
BMI_calc <- function(weight_kg, height_cm) {
  bmi <- weight_kg / ( (height_cm / 100)^2 )
  return(bmi)
}

BMI_calc(70, 175)

# adding a BMI column to the df frame
df <- data.frame(
  ID = 1:5,
  Age = c(25, 34, 28, 52, 40),
  Gender = c("Female", "Male", "Female", "Male", "Female"),
  Height = c(165, 180, 170, 175, 168),
  Weight = c(60, 80, 65, 75, 58),
  Health_status = c("Good", "Average", "Good", "Poor", "Good")
)

df$BMI <- BMI_calc(df$Weight, df$Height)
df



calc_stats <- function(x) {
  results <- list(
    mean = mean(x),
    median = median(x),
    min = min(x),
    max = max(x)
  )
  return(results)
}

stats_age <- calc_stats(df$Age)
stats_age