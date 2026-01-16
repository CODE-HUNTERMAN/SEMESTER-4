# Ques 1
vector = c(5,10,15,20,25)
print(paste("Max of vector: ", max(vector)))
print(paste("Min of vector: ", min(vector)))

# Ques 2
a = readline(prompt = "Enter number to find factorial of: ")
a = as.integer(a)

if (a < 0) {
  print("Negative number entered or invalid input!!")
} else {
  print(paste("Factorial of input:", factorial(a)))
}

# Ques 3
n <- readline(prompt = "Enter number (n) to find first n terms of Fibonacci Sequence: ")
n <- as.integer(n)

fib_seq <- function(x) {
  if (x <= 0) {
    return("Invalid input! Enter a positive integer.")
  } else if (x == 1) {
    return(0)
  } else {
    ans <- numeric(x)  # Initialize a numeric vector of length x
    ans[1] <- 0
    ans[2] <- 1
    for (i in 3:x) {
      ans[i] <- ans[i - 1] + ans[i - 2]
    }
    return(ans)  # Return the Fibonacci sequence
  }
}

if (is.na(n) || n < 0) {
  print("Negative number entered or invalid input!!")
} else {
  print(fib_seq(n))
}

# Ques 4
a <- readline(prompt = "Enter 1st input: ")
a <- as.integer(a)
b <- readline(prompt = "Enter 2nd input: ")
b <- as.integer(b)

cat("Options:\n1. Addition\n2. Subtraction\n3. Multiplication\n4. Division\n")
option <- readline(prompt = "Enter the function you want to perform: ")
option <- as.integer(option)

addition <- function(x, y) {
  return(x + y)
}

subtraction <- function(x, y) {
  return(x - y)
}

multiplication <- function(x, y) {
  return(x * y)
}

division <- function(x, y) {
  if (y == 0) {
    return("Error: Division by zero is not allowed!")
  } else {
    return(x / y)
  }
}

if (option == 1) {
  ans <- addition(a, b)
  cat("Addition of the entered values is:", ans, "\n")
} else if (option == 2) {
  ans <- subtraction(a, b)
  cat("Subtraction of the entered values is:", ans, "\n")
} else if (option == 3) {
  ans <- multiplication(a, b)
  cat("Multiplication of the entered values is:", ans, "\n")
} else if (option == 4) {
  ans <- division(a, b)
  cat("Division of the entered values is:", ans, "\n")
} else {
  cat("Invalid option! Please select a valid operation.\n")
}

# better solution to this ~~
a = as.integer(readline(prompt = "Enter 1st input: "))
b = as.integer(readline(prompt = "Enter 2nd input: "))

calculate = function(x, y, option){
  switch(option, 
         "1" = x + y,
         "2" = x - y,
         "3" = x * y,
         "4" = if (y == 0) "Division by zero is not allowed !" else x / y,
         ) 
}

cat("Options:\n1. Addition\n2. Subtraction\n3. Multiplication\n4. Division\n")

# Output result
result <- calculate(a, b, option)
cat("Result:", result, "\n")

# Ques 5
x <- c(1, 2, 3, 4, 5)
y <- c(10, 20, 15, 30, 25)
categories <- c("A", "B", "C", "D", "E")
values <- c(40, 25, 15, 10, 10)

# 1️⃣ Line Plot
plot(x, y, type = "o", col = "blue", main = "Line Plot", xlab = "X Axis", ylab = "Y Axis")

# 2️⃣ Scatter Plot
plot(x, y, col = "red", pch = 16, main = "Scatter Plot", xlab = "X Axis", ylab = "Y Axis")

# 3️⃣ Bar Plot
barplot(y, names.arg = categories, col = "lightblue", main = "Bar Plot", xlab = "Categories", ylab = "Values")

# 4️⃣ Pie Chart
pie(values, labels = categories, col = rainbow(length(categories)), main = "Pie Chart")

# 5️⃣ Histogram
hist(rnorm(1000), col = "purple", main = "Histogram", xlab = "Value", ylab = "Frequency", breaks = 20)

# 6️⃣ Box Plot
boxplot(y, main = "Box Plot", col = "orange", ylab = "Values")

# 7️⃣ Density Plot
plot(density(rnorm(1000)), col = "green", main = "Density Plot", xlab = "Value", ylab = "Density")

# Reset layout to default
par(mfrow = c(1, 1))

