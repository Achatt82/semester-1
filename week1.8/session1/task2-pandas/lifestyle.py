import pandas

data = pandas.read_csv("lifestyle_data.csv")

# What data type is `data` as output from the `read_csv()` method?
# it's a DataFrame
print(type(data))

# For each of the following pieces of information, try and use pandas to find the answer from the dataset in 'data'
# - You can open the csv file to see what data is available.
# - Use the pandas documentation to explore functions that you can use.
# - Leave your code under the comments.

# Find the total number of students
print("students:", len(data))

# Find the mean average GPA of the students
print("mean GPA:", data["GPA"].mean())

# Find the standard deviation of how much sleep students get per day
print("sleep std:", data["Sleep_Hours_Per_Day"].std())

# Find the maximum amount of study hours per day
print("max study hours:", data["Study_Hours_Per_Day"].max())

# Sort the students by social hours per day ascending (lowest -> highest)
print(data.sort_values("Social_Hours_Per_Day"))

# Add a column 'Total_hours' which adds together all the Hours_Per_Day columns into one
data["Total_hours"] = (
    data["Study_Hours_Per_Day"]
    + data["Extracurricular_Hours_Per_Day"]
    + data["Sleep_Hours_Per_Day"]
    + data["Social_Hours_Per_Day"]
    + data["Physical_Activity_Hours_Per_Day"]
)
print(data[["GPA", "Total_hours"]].head())

# Filter all students with a 'high' stress level, and all the students with a 'low' stress level.
# Can you work out whether having a higher stress level leads to a higher GPA?
high = data[data["Stress_Level"] == "High"]
low = data[data["Stress_Level"] == "Low"]
print("high stress mean GPA:", high["GPA"].mean())
print("low stress mean GPA:", low["GPA"].mean())
# the high stress group actually has a higher average GPA in this file
# that doesn't mean stress causes a better GPA, it's just what the numbers show
