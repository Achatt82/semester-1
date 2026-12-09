
# Input
temperature = int(input("Enter machine temperature in Celsius: "))
pressure = int(input("Enter machine pressure in PSI: "))
status = int(input("Enter machine status (1 = Operating, 0 = Stopped): "))

# Temperature
if temperature > 80:
    print("WARNING: Temperature is too high! Shut down the machine.")
elif temperature >= 50:
    print("Temperature is within safe limits.")
else:
    print("Temperature is low. No action needed.")

# Pressure
if pressure > 100:
    print("WARNING: High pressure detected! Maintenance required.")
elif pressure >= 70:
    print("Pressure is stable.")
else:
    print("Pressure is low. System is operating normally.")

# Status
if status == 1:
    if temperature > 80 or pressure > 100:
        print("UNSAFE CONDITIONS! Shut down the machine immediately.")
    else:
        print("Machine is running normally.")

elif status == 0:
    print("Machine is stopped. No immediate action needed.")

else:
    print("Invalid machine status entered.")