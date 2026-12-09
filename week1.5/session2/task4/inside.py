# Week 1.5, Session 2: Task 4

from geometry import Circle, Point

circle = Circle(5, Point(0, 0))
inside_point = Point(3, 0)
edge_point = Point(3, 4)
outside_point = Point(6, 0)

print(f"{inside_point} in circle? {inside_point in circle}")
print(f"{edge_point} in circle? {edge_point in circle}")
print(f"{outside_point} in circle? {outside_point in circle}")
