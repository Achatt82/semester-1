# Week 1.3, Session 1: Task 1b

fruit = ['apple','pear','banana','orange']

# loop through the list
while fruit:
	print(fruit.pop())


# Why does this work?

""" 
It works because the while loop iterates for as long as the fruit list has 
items, and pop removes and returns the last item in the list each time the
loop is run. This is why the loop does not run forever, as the the list is decreasing
in size each iteration.
"""

# What features of Python does it rely on?

"""
It relies on iteration, list data structures, and the pop method.
"""