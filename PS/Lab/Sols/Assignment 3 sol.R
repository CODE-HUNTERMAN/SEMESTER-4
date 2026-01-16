# Ques 1
size <- 12  # Number of dice
prob <- 1/6 # Probability of rolling a 6

# Compute P(7 ≤ X ≤ 9) using cumulative probabilities
p_7_to_9 <- pbinom(9, size, prob) - pbinom(6, size, prob)

# Print result
print(paste("P(7 ≤ X ≤ 9):", round(p_7_to_9, 4)))

# Ques 2
mean_score = 72
deviation_score = 15.2
required = 84

p_84_more = 1 - pnorm(required, mean = mean_score, sd = deviation_score)
# or using z score  
z = (required - mean_score) / devaition_score
ans = 1 - z
 
print(paste("Percentage of students scoring 84 or more:", round(p_84_more * 100, 2), "%"))
print(paste("Percentage of students scoring 84 or more using Z score:", round(ans * 100, 2), "%"))

# Ques 3
# First part: P(X = 0) when X ~ Poisson(λ = 5)
p_no_cars <- dpois(0, lambda = 5)
print(paste("P(X = 0):", round(p_no_cars, 4)))

# Second part: P(48 ≤ Y ≤ 50) when Y ~ Poisson(λ = 50)
p_48_to_50 <- ppois(50, lambda = 50) - ppois(47, lambda = 50)
print(paste("P(48 ≤ Y ≤ 50):", round(p_48_to_50, 4)))

# Ques 4
N <- 250  # Total processors
K <- 17   # Defective processors
n <- 5    # Sample size
k <- 3    # Desired defective processors

# Compute probability using dhyper()
p_x_3 <- dhyper(k, K, N-K, n)

# Print result
print(paste("P(X = 3):", round(p_x_3, 4)))

# Ques 5
n <- 31   # Sample size
p <- 0.447  # Probability of success

# (a) Binomial distribution
cat("X follows Binomial(n=31, p=0.447)\n")

# (b) Plot PMF
x_vals <- 0:n
pmf_vals <- dbinom(x_vals, size = n, prob = p)

plot(x_vals, pmf_vals, type = "h", col = "blue", lwd = 2, main = "PMF of X",
     xlab = "Number of Students (X)", ylab = "P(X = k)")

# (c) Plot CDF
cdf_vals <- pbinom(x_vals, size = n, prob = p)

plot(x_vals, cdf_vals, type = "s", col = "red", lwd = 2, main = "CDF of X",
     xlab = "Number of Students (X)", ylab = "P(X ≤ k)")

# (d) Mean, Variance, Standard Deviation
mean_X <- n * p
var_X <- n * p * (1 - p)
sd_X <- sqrt(var_X)

cat("Mean:", mean_X, "\nVariance:", var_X, "\nStandard Deviation:", sd_X, "\n")


