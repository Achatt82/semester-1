
import matplotlib.pyplot as plt  # import library

x = [ k for k in range(0, 12) ]  # create a range for the data
y = [ k*k for k in x ]      # create a simple function y=x^2

plt.plot(x, y, marker="o", label="y = x^2")  # create a 2d plot
plt.scatter(x, y, color="red")  # same points as a scatter, just to try it

plt.xlabel("x")
plt.ylabel("y = x squared")  # annotate
plt.title("squares from 0 to 11")
plt.legend()
plt.annotate("top", xy=(11, 121), xytext=(7, 110),
             arrowprops={"arrowstyle": "->"})

plt.show()  # display

# Test the example as is on the slides
# - Modify the data and the range
# - Plot in different ways
# Read matplotlib documentation
# - Test some other plotting functions
# changed the range to 0-11, added markers, a scatter and an arrow
