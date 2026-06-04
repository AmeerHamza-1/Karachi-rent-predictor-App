import pandas as pd
import numpy as np
import random

random.seed(42)
np.random.seed(42)

# Karachi areas with their base rent multiplier
areas = {
    "DHA":              1.8,
    "Clifton":          1.7,
    "Gulshan-e-Iqbal":  1.0,
    "North Nazimabad":  0.95,
    "Federal B Area":   0.9,
    "Nazimabad":        0.85,
    "Saddar":           0.8,
    "Korangi":          0.7,
    "Landhi":           0.65,
    "Orangi Town":      0.6,
}

types = ["Apartment", "House"]

data = []

for _ in range(500):  # Generate 500 houses
    area      = random.choice(list(areas.keys()))
    prop_type = random.choice(types)
    bedrooms  = random.randint(1, 5)
    bathrooms = random.randint(1, bedrooms)  # bathrooms <= bedrooms
    size_sqft = random.randint(400, 4000)

    # Base rent calculation (realistic Karachi pricing)
    base_rent = size_sqft * 35  # PKR per sqft base

    # Apply area multiplier
    base_rent *= areas[area]

    # Bedrooms add value
    base_rent += bedrooms * 3000

    # House costs more than apartment
    if prop_type == "House":
        base_rent *= 1.2

    # Add some random noise to make it realistic
    noise = random.uniform(0.9, 1.1)
    rent  = int(base_rent * noise)

    # Round to nearest 500
    rent = round(rent / 500) * 500

    data.append({
        "Area":       area,
        "Type":       prop_type,
        "Bedrooms":   bedrooms,
        "Bathrooms":  bathrooms,
        "Size_Sqft":  size_sqft,
        "Rent_PKR":   rent
    })

df = pd.DataFrame(data)
df.to_csv("karachi_rent.csv", index=False)

print("✅ Dataset created!")
print(f"Total records: {len(df)}")
print("\nSample data:")
print(df.head(10))
print("\nRent range:")
print(f"Min: PKR {df['Rent_PKR'].min():,}")
print(f"Max: PKR {df['Rent_PKR'].max():,}")
print(f"Avg: PKR {int(df['Rent_PKR'].mean()):,}")