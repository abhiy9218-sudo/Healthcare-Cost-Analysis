
# Loading dataset 
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv("Healthcare Cost Analysis.csv")

print(df.head())
print(df.info())
print(df.describe())

# missing Values 
df.isnull().sum()
# Duplicate Recoords
df.duplicated().sum()

# Age Group 
df["Age_Group"] = pd.cut(
    df["age"],
    bins=[0,25,35,45,55,100],
    labels=["18-25","26-35","36-45","46-55","56+"]
)
print(df["Age_Group"].value_counts())

# BMI Category 
df["BMI_Category"] = pd.cut(
    df["bmi"],
    bins=[0,18.5,25,30,100],
    labels=["Underweight","Normal","Overweight","Obese"]
)
print(df["BMI_Category"].value_counts())

# Correlation
plt.figure(figsize=(8,5))
sns.heatmap(
    df[['age','bmi','children','charges']].corr(),
    annot=True,
    cmap='coolwarm'
)
plt.show()

# Healthcare Cost Distribution 
sns.histplot(df['charges'], kde=True)
plt.title("Healthcare Cost Distribution")
plt.show()

# Smoking Impact 
sns.boxplot(
    data=df,
    x='smoker',
    y='charges'
)
plt.show()

# Region Analysis 
df.groupby('region')['charges'].mean().sort_values().plot(
    kind='bar',
    color='skyblue'
)
plt.title("Average Charges by Region")
plt.show()

# BMI vs Charges 
sns.scatterplot(
    data=df,
    x='bmi',
    y='charges',
    hue='smoker'
)
plt.show()
