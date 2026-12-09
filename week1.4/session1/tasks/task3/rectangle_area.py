# Week 1.4, Session 1: Task 3

def rectangle_area(width, height):
    # Returns area of a rectangle
    area = width * height
    return area


def even_integers(limit):
    # Even numbers from 0 to the limit inclusive
    evens = []
    for number in range(limit + 1):
        if number % 2 == 0:
            evens.append(number)
    return evens


def mean_average(numbers):
    # Takes sum of numbers and divides by the number of values
    total = sum(numbers)
    average = total / len(numbers)
    return average


# Test cases
print(f"Area is {rectangle_area(4, 5)}")
print(f"Even integers: {even_integers(10)}")
print(f"Mean is {mean_average([2, 4, 6, 8])}")
