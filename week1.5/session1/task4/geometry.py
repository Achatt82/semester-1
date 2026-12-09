# Week 1.5, Session 1: Task 4

"""
Classes for working with two-dimensional geometry.
"""

import math


class Point:
    """
    A Point in 2D space.
    """

    def __init__(self, x, y):
        """
        Creates a Point, given x and y coordinates.
        """
        self.x = x
        self.y = y

    def distance(self):
        """
        Returns the distance of this Point from the origin.
        """
        return math.hypot(self.x, self.y)

    def distance_to(self, other):
        """
        Returns the distance from this Point to another Point.
        """
        return math.hypot(self.x - other.x, self.y - other.y)


class Circle:
    """
    A circle, represented by its radius and centre.
    """

    def __init__(self, radius, centre=Point(0.0, 0.0)):
        """
        Creates a Circle from a radius and a centre Point.

        The centre is optional. If it is left out, the circle is placed
        at the origin.
        """
        self.radius = radius
        self.centre = centre

    def area(self):
        """
        Returns the area of this circle.
        """
        return math.pi * self.radius * self.radius

    def perimeter(self):
        """
        Returns the perimeter of this circle.
        """
        return 2.0 * math.pi * self.radius


# Don't add any testing code to this file!
