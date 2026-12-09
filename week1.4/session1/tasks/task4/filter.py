# Week 4, Session 1: 

# Your are given the function filter_positive_numbers with a docstring.
# Can you identify the inconsistency between the docstring and the implementation?

# Your task is to update the docstring to reflect what the function does.


def filter_positive_numbers(numbers):
    """
    Keeps the positive numbers from the list and drops the rest.
    Zero and negative numbers are not included.

    Args:
        numbers: A list of integers.

    Returns:
        A list containing only the positive integers.
    """
    return [num for num in numbers if num > 0]
