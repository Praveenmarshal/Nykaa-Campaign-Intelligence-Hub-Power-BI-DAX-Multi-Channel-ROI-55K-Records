import pandas as pd
import numpy as np

df = pd.read_csv("nykaa_campaign_data.csv")

# preview data
df.head()


# dataset shape
print("Rows and Columns:", df.shape)

# column names
print(df.columns)

# data types
df.info()

df.isnull().sum()

duplicates = df.duplicated().sum()
print("Duplicate rows:", duplicates)

df = df.drop_duplicates()

df["Date"] = pd.to_datetime(df["Date"], format="%d-%m-%Y")

df["Year"] = df["Date"].dt.year
df["Month"] = df["Date"].dt.month

df[df["Clicks"] > df["Impressions"]]
df[df["Leads"] > df["Clicks"]]
df[df["Conversions"] > df["Leads"]]

df = df[df["Clicks"] <= df["Impressions"]]
df = df[df["Leads"] <= df["Clicks"]]
df = df[df["Conversions"] <= df["Leads"]]

df["CTR"] = df["Clicks"] / df["Impressions"]

df["Conversion_Rate"] = df["Conversions"] / df["Leads"]

df.describe()

df.to_csv("clean_nykaa_campaign_data.csv", index=False)
