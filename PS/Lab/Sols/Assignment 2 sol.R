# Ques 1 a)
A <- c(rep("G", 20), rep("S", 30), rep("B", 50))
space = sample(x = A, size=10)
space

# Ques 1 b)
possible = c("Success", "Failure")
probs = c(0.9, 0.1)
suregery_prob = sample(possible, 10, replace = TRUE, prob = probs)
suregery_prob

# Ques 2 a)
N=5000; # Number of simulations
sum=0;
number_of_people = 50
for (val in 1:N)
{
  a=as.integer(any(duplicated(sample(365, replace = TRUE))))
  sum=sum+a;
}
probability=sum/N;
print(probability)

# ~~ another approach ~~
simulate_bday = function(n, trials = 10000){
  count_matches = 0
  
  for(i in 1:trials){
    birthdays = sample(1:365, size = n, replace = TRUE)
    if (length(unique(birthdays)) < n){ # would be true for matched bdays
      count_matches = count_matches + 1
    }
  }
  
  return (count_matches / trials) # probability
}

ans2a = simulate_bday(75) # input takes number of people in room
print(ans2a)

# Ques 2b
find_min_n <- function(max_people, trials = 10000) {
  for (n in 1:max_people) {  # Iterating from n = 1 to 100
    prob <- simulate_bday(n, trials)
    if (prob > 0.5) {
      return(n)  # Return the first n where probability exceeds 0.5
    }
  }
}

smallest_n <- find_min_n(100)
cat("The smallest value of n where probability > 0.5 is:", smallest_n, "\n")

# Ques 3)
conditional_prob = function(A_given_B, P_A, P_B){
  # Using bayes' theorem
  B_given_A = (A_given_B * P_B) / P_A
  return(B_given_A)
}

# given in ques
cloudy = 0.4
rain = 0.2
cloud_given_rain = 0.85
rain_given_cloud = conditional_prob(cloud_given_rain, cloudy, rain)
print(rain_given_cloud)

# Ques 4) 
data(iris)
# a)
head(iris)
# (b) 
print(str(iris))

# (c) 
print(range(iris$Sepal.Length))

# (d) 
print(mean(iris$Sepal.Length))

# (e) 
print(median(iris$Sepal.Length))

# (f) 
quartiles <- quantile(iris$Sepal.Length, c(0.25, 0.75))
iqr_value <- IQR(iris$Sepal.Length)
print(paste("Q1:", quartiles[1], "Q3:", quartiles[2], "IQR:", iqr_value))

# (g) 
print(sd(iris$Sepal.Length))
print(var(iris$Sepal.Length))

# (h) 
print(summary(iris[,1:4]))

# (i) 
print(summary(iris))

#q5
calculate_mode <- function(x) {
  uniq = unique(x)
  print(uniq)
  freq = tabulate(match(x, uniq))
  print(freq)
  mode_val = uniq[which.max(freq)]
  return (mode_val)
}

data_vector <- c(1, 2, 2, 3, 4, 4, 4, 5, 6, 6, 6, 7)
mode_result <- calculate_mode(data_vector)
print(paste("Mode(s):", mode_result))

# ~~ another approach
finding_mode <- function(x) {
  unique_values <- unique(x)
  unique_values[which.max(tabulate(match(x, unique_values)))]
}

x <- c(1, 2, 2, 3, 4, 4, 4, 5, 6, 6, 6, 7)
finding_mode(x)
