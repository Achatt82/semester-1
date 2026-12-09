# Week 4, Session 1

# You are given the function mystery_func. 
# Inspect the code in the function
# Your task is to write a corresponding docstring
# - what the function does 
# - what is the input data and type
# - what is the return value and type


# function implementation

def mystery_func(string):
    """
    Counts how many uppercase and lowercase letters are in a string.
    Digits, spaces and punctuation are ignored.

    Args:
        string (str): The text to inspect.

    Returns:
        tuple: (uppercase count, lowercase count), both integers.
    """
    upper = 0
    lower = 0

    for ch in string:
        if ch.isupper():
            upper += 1
        if ch.islower():
            lower += 1
    return (upper, lower)


# testing

print(mystery_func("abc"))
print(mystery_func("The quick Brown Fox!"))
print(mystery_func("012345"))
print(mystery_func("ABC"))


# Can you predict the output of the following lines of code?
# Uncomment the lines of code one by one and run the program
# to see if you are right?

# "X" has one uppercase letter, so this should print (1, 0)
print(mystery_func("X"))

# none of these characters are letters, so this should print (0, 0)
print(mystery_func("[2, 3]"))
