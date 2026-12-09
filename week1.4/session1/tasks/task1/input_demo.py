# Week 1.4, Session 1: Task 1

# input() reads a line of text from the user by allowing them to input into the console.
# It takes an optional prompt parameter of type string and always returns a string.

name = input("Enter your name: ")
age = input("Enter your age: ")

print(f"Name: {name}")
print(f"Age entered: {age}")
print(f"Type of the value from input(): {type(age)}")
