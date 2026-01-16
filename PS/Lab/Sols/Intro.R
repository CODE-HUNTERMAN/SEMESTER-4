# Basic Arithmetic
a <- 10
b <- 20
sum <- a + b   # Addition
diff <- b - a  # Subtraction
prod <- a * b  # Multiplication
quot <- b / a  # Division
power <- a^2   # Exponentiation

# Print results
print(paste("Sum:", sum))
print(paste("Difference:", diff))
print(paste("Product:", prod))
print(paste("Quotient:", quot))
print(paste("Power:", power))

# Working with Vectors
vec <- c(1, 2, 3, 4, 5)  # Create a vector
print("Vector elements:")
print(vec)

# Vectorized Operations
vec_squared <- vec^2
print("Squared Vector:")
print(vec_squared)

# Creating Matrix
mat <- matrix(c(1,2,3,4), nrow = 2, ncol = 2)
print("Matrix: ")
print(mat)

mat3 = matrix(c(1,2,3,4,5,6,7,8,9), nrow = 3, ncol = 3)
print("A 3x3 Matrix: ")
mat3

# Creating a list
c <- list("First element", "Second element", "Third Element")
print("List: ")
print(c)

# Creating an array
A = c(1,2,3)
B = c(4,5,6,7,8)
arr = array(c(A, B), dim = c(4,2,1))
arr

arr4 = array(1:100, dim=c(4,4,2))
print("Printing 2 4x4 Matrices: ")
arr4

# Create a data frame
Data_Frame <- data.frame (
  Training = c("Strength", "Stamina", "Other"),
  Pulse = c(100, 150, 120),
  Duration = c(60, 30, 45)
)
print("Printing a Dataframe")
Data_Frame

summary(Data_Frame)

print("Accessing different elements of a dataframe: ")
Data_Frame[1]
Data_Frame[['Training']]
Data_Frame$Training

# Basic Statistics
mean_val <- mean(vec)
sum_val <- sum(vec)
print(paste("Mean:", mean_val))
print(paste("Sum:", sum_val))

# Conditional Statements
if (mean_val > 3) {
  print("The mean is greater than 3.")
} else {
  print("The mean is 3 or less.")
}

# Loops
print("Looping through vector:")
for (i in vec) {
  print(paste("Element:", i))
}

# Functions
my_function <- function(x) {
  return(x^2)
}
print("Applying function to a number:")
print(my_function(4))

# Plotting (Simple Visualization)
x <- seq(-10, 10, by = 0.1)
y <- x^2
plot(x, y, type = "l", col = "blue", main = "Simple Plot", xlab = "X-Axis", ylab = "Y-Axis")

# Data Frames
data <- data.frame(
  Name = c("Alice", "Bob", "Charlie"),
  Age = c(25, 30, 35),
  Score = c(85, 90, 88)
)
print("Data Frame:")
print(data)

# Plotting
x = c(1,2,3)
y = c(3,4,5)
plot(x, y, main="My Graph", xlab="The x-axis", ylab="The y axis", col = "red", cex = 2, pch=11, type="o" )

plot(1:20, type = "l", col = "green")

# If else conditions
a = 10
b = 20
c = -5
disc = b^2 - 4 * a * c
if(disc > 0)
  {print("Roots are unique and real")}
else if(disc == 0)
  {print("Roots are equal and real")}
else{
  print("Roots are imaginary")
}

#For loops
for (i in 1:5) {
  if (i == 3) next
  print(i)
}

for (k in 1:3) {  
  for (l in 1:2) {  
    print(paste("Outer:", k, "Inner:", k))
  }
}

for (i in 1:10) {
  if (i == 5) {
    break  
  }
  if (i %% 2 == 0) { 
    next  
  }
  print(i)  
}

for (x in 1:10){
  print(x)
}


# factorial
var = readline(prompt = "Enter any number : ");
var = as.integer(var);
print(var)
fac = 1;
for(i in 1:var){
  fac = fac * i; 
}
print("Factorial of the number entered: ")
print(fac);

# Fibonacci series
var = readline(prompt = "Enter no of fibonacci numbers you want: ")
var = as.integer(var);
a<-0
b<-1
c<-0
for (i in 1:var) {
  
    print(c)
    a<-b
    b<-c
    c<-a+b

}

# max and min
my_vector <- c(10, 5, 15, 2, 8)
max_value <- max(my_vector)
print("Vector: ")
my_vector
print(paste("Maximum of vector: ", max_value))
print(paste("Minimum of vector: ", min(my_vector)))

# Calculator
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

