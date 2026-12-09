# Week 1.6, Session 1: Task 5

from dataset import QuakeDataset
from feed import QuakeFeed

level = input("Enter a significance level (all, 1.0, 2.5, 4.5, significant): ")
period = input("Enter a time period (hour, day, week, month): ")

feed = QuakeFeed(level, period)
dataset = QuakeDataset(feed)
dataset.read_feed()

print(dataset)
print(f"Mean depth = {dataset.mean_depth():.2f} km")
print(f"Mean magnitude = {dataset.mean_magnitude():.1f}")
print()

strongest = dataset.strongest_quake()
when = strongest.when
print(f"Strongest quake occurred at {when:%H:%M:%S} on {when:%Y-%m-%d}")
print(f"at {strongest.longitude}° longitude, {strongest.latitude}° latitude")
print(f"The depth was {strongest.depth} km")
print(f"The magnitude was {strongest.magnitude}")
