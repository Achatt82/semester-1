import random

# Read names from a file

with open("names.txt") as infile:
    names = [ line.strip() for line in infile ]

# Ask user to enter a number, then randomly choose that many names
# from the list, avoiding any duplicate choices
how_many = int(input("How many names do you want? "))

if how_many > len(names):
    print("there aren't that many names in the file")
else:
    chosen = []
    while len(chosen) < how_many:
        pick = random.choice(names)
        if pick not in chosen:
            chosen.append(pick)

    # Display the chosen names, one per line
    for name in chosen:
        print(name)
