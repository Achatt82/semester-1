# Week 1.5, Session 1: Task 3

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


# Finally, add code here to demonstrate use of Point

origin = Point(0, 0)
point = Point(3, 4)

print(f"x = {point.x}, y = {point.y}")
print(f"Distance from the origin: {point.distance()}")
print(f"Distance to (0, 0): {point.distance_to(origin)}")
