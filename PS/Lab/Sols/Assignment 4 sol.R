# Ques 1
x = c(0, 1, 2, 3, 4) 
p = c(0.41, 0.37, 0.16, 0.05, 0.01)

expected_value_1 = sum(x * p)
print(paste("using sum: ", expected_value_1))

expected_value_2 = weighted.mean(x, p)
print(paste("using weighted.mean(): ", expected_value_1))

expected_value_3 = c(x %*% p)
print(paste("using matrix multiplication: ", expected_value_1))

# Ques 2
f1 = function(t) {
  t * (0.1 * exp(-0.1 * t))
}

ans2 = integrate(f1, 0, Inf)

print(paste("Answer 2: ", ans2$value))

# Ques 3
X = c(0, 1, 2, 3) 
p = c(0.1, 0.2, 0.2, 0.5)  

total_books = 3
sell_price = 12
return_price = 2
cost_price = 6

Y = (X * sell_price) + ((total_books - X) * return_price) - (total_books * cost_price) # better than hardcoding

ans3 = sum(Y * p)
print(paste("Answer 3: ", ans3))

# Ques 4
moment <- function(t, k) {
  (t^k) * (0.5 * exp(-abs(t)))
}

first_moment = integrate(moment, lower = 1, upper = 10, k = 1)$value
second_moment = integrate(moment, lower = 1, upper = 10, k = 2)$value

variance = second_moment - (first_moment^2)

cat("Mean (First Moment):", first_moment, "\n",
    "Second Moment:", second_moment, "\n",
    "Variance:", variance, "\n")

# Ques 5
fx = function(x){
  (3/4) * (1/4)^(x - 1)
}


gy = function(y){
  y = sqrt(y)
  (3/4) * (1/4)^(y - 1)
} 

print(paste("P(Y) for x = 3: ", gy(3)))

X_values = 1:5
y_values = X_values^2
py = sapply(y_values, gy)

expected_value = sum(y_values * py)
variance = sum(y_values^2 * py) - expected_value ^ 2

print(paste("Expected Value: ", expected_value))
print(paste("Variance: ", variance))



