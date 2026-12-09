# A bad class implementation

# What does the runtime error mean?
# Point() is called with two values, but __init__ has no self parameter.
# Python uses the first value as x_coordinate and then still expects y_coordinate,
# so it raises TypeError: missing 1 required positional argument: 'y_coordinate'.
# How do we fix the code?
# Add self as the first parameter, then store the coordinates as self.x and self.y.

class Point:
    """
    A point in 2D space.
    """

    def __init__(x_coordinate, y_coordinate):
        """
        Creates a Point, given x & y coordinates.
        """
        x = x_coordinate
        y = y_coordinate


p = Point(1.5, 2.0)
print(p.x)
print(p.y)
