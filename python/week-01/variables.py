# Python Crash Course, chapter 2: variables and simple data types

# 1. storing value in variables and printing them
name = "James Bond"
age = 37
city = "Cape Town"
print(f"{name} is {age} years old and was born in {city}.")

# 2. cleaning up names
name = " nEo mANdela "
name = name.title()
name = name.strip()
print(name)

# 3. calculations 
employee_name = "Linda van der Merwe"
job = "Accountant"
salary = 35_750
income_tax = 0.175
tax = salary * income_tax
net_salary = salary - tax
print(f"{employee_name} is an {job} and earns R{salary}. She pays R{tax:.2f} in tax and her net salary is R{net_salary:.2f}.")

# 4. printing values using type()
print(type(5))  # whole number
print(type(3.14))  # decimal number
print(type("Welcome to club Paradise!"))  # string


# 5. mathematical operations
#division
num = 17 / 5  # floating-point division: returns a decimal number
print(num)

num = 17 // 5  # integer division: divides and drops the decimal 
print(num)

num = 17 % 5  # remainder division: return only what is left over
print(num)
