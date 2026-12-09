import random

# Get user to input how many random numbers they want
how_many = int(input("How many random numbers? "))

# Generate this many random numbers
numbers = []
for i in range(how_many):
    numbers.append(random.randint(1, 50))

# Write the random numbers to a file named random.txt, one number per line
with open("random.txt", "w") as outfile:
    for n in numbers:
        outfile.write(str(n) + "\n")

print("wrote", how_many, "numbers to random.txt")
