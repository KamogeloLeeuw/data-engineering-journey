message = "Hello Python world!"
print(message)

message = "Hello Python Crash Course world!"
print(message)

name = "Kevin"
age = 21
city = "Pretoria"
print(f"{name} is {age} years old and lives in {city}.")

name = "ada lovelace"
print(name.title())

name = "Ada Lovelace"
print(name.upper())
print(name.lower())

# using variables in strings
first_name = "ada"
last_name = "lovelace"
full_name = f"{first_name} {last_name}"
message = f"Hello, {full_name.title()}!"
print(message)


# adding whitespace to strings with tabs or newlines
print("\tPython")

# add a newline in a string
print("Languages:\nPython\nC\nJavaScript")
print("Languages:\n\tPython\n\tC\n\tJavaScript")

# stripping whitespace
favorite_language = 'python v3.6 '
print(favorite_language)
# removes whitespace at the end of the string
print(favorite_language.rstrip())

# removes whitespace at the beginning of the string
favorite_language = ' python v3.6 '
print(favorite_language.lstrip())

# removes whitespace at both ends of the string
favorite_language = ' python v3.6 '
print(favorite_language.strip())


#removing prefixes
name = 'James Bond'
print(name.removeprefix('James '))

num = 4//2
print(num)