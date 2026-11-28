import numpy as np

print("NumPy Version:", np.__version__)
print("Welcome to Day 4 - NumPy")


numbers = np.array([10, 20, 30, 40, 50])

print(numbers)
print("Array Type:", type(numbers))
print("Dimensions:", numbers.ndim)


# Two Dimensional Array
import numpy as np

data = np.array([
    [10, 20, 30],
    [40, 50, 60]
])

print(data)
print("Dimensions:", data.ndim)
print("Shape:", data.shape)


# Important NumPy Array Functions
import numpy as np

# Create arrays
a = np.array([10, 20, 30, 40, 50])

# Zeros
print("Zeros:", np.zeros(5))

# Ones
print("Ones:", np.ones(5))

# Range
print("Range:", np.arange(1, 11))

# Evenly spaced numbers
print("Linspace:", np.linspace(1, 10, 5))

# Identity matrix
print("Identity Matrix:\n", np.eye(3))



# Array Indexing and Slicing
import numpy as np

numbers = np.array([10, 20, 30, 40, 50, 60])

print("First Element:", numbers[0])
print("Last Element:", numbers[-1])

# Slicing
print("First Three:", numbers[:3])
print("Middle Elements:", numbers[2:5])

# Update an element
numbers[0] = 100

print("Updated Array:", numbers)


# Mathematical Operations
import numpy as np

a = np.array([10, 20, 30, 40])
b = np.array([5, 10, 15, 20])

print("Addition:", a + b)
print("Subtraction:", a - b)
print("Multiplication:", a * b)
print("Division:", a / b)
print("Square:", a ** 2)


# Statistical Functions
import numpy as np

salary = np.array([25000, 30000, 35000, 40000, 50000])

print("Mean:", np.mean(salary))
print("Median:", np.median(salary))
print("Minimum:", np.min(salary))
print("Maximum:", np.max(salary))
print("Standard Deviation:", np.std(salary))
print("Variance:", np.var(salary))
print("Sum:", np.sum(salary))


# Reshape Arrays
import numpy as np

numbers = np.arange(1, 13)

matrix = numbers.reshape(3, 4)

print("Original Array:")
print(numbers)

print("\nReshaped Array:")
print(matrix)


# Mini Data Analytics Project
# Project: Student Marks Analysis using NumPy

import numpy as np

# Student marks dataset
marks = np.array([
    78, 85, 90, 65, 88,
    92, 75, 80, 95, 70
])

# Statistical analysis
average = np.mean(marks)
median = np.median(marks)
highest = np.max(marks)
lowest = np.min(marks)

# Students scoring above average
above_average = marks[marks > average]

# Students who passed (marks >= 40)
passed = marks[marks >= 40]

# Students scoring 80 or above
high_scorers = marks[marks >= 80]

print("STUDENT PERFORMANCE ANALYSIS")
print("-----------------------------")

print("Total Students:", len(marks))
print("Average Marks:", average)
print("Median Marks:", median)
print("Highest Marks:", highest)
print("Lowest Marks:", lowest)

print("Above Average:", above_average)
print("Passed Students:", len(passed))
print("High Scorers:", high_scorers)
print("High Scorer Count:", len(high_scorers))


