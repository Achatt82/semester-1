# See README.md for instructions on what to do this program

import random

# random.seed() fixes the sequence, so you get the same numbers every run
# changing the seed (I tried 25) gives a different sequence, but it still repeats
# with the line commented out, the numbers change each time the program runs
# random.seed(10)

num1 = random.randint(1, 100)
num2 = random.randint(1, 100)
num3 = random.randint(1, 100)

print(num1, num2, num3)
