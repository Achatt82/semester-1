# Another bad class implementation

# What does the runtime error mean?
# The constructor runs, but x and y are local variables. They are not stored
# on the object, so print(p.x) raises AttributeError.
# How do we fix the code?
# Assign the coordinates to self.x and self.y.

class Point:
    """
    A point in 2D space.
    """

    def __init__(self, x_coordinate, y_coordinate):
        """
        Creates a Point, given x & y coordinates.
        """
        x = x_coordinate
        y = y_coordinate


p = Point(1.5, 2.0)
print(p.x)
print(p.y)
