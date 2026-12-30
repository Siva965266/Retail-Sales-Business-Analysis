"""Starter analysis for Retail Sales & Business Analysis.
Dataset is synthetic demonstration data; validate before publishing findings.
"""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

DATA_PATH = Path(__file__).resolve().parents[1] / "dataset" / "raw" / "retail_sales.csv"
df = pd.read_csv(DATA_PATH)

print("Shape:", df.shape)
print("\nData types and non-null counts:")
print(df.info())
print("\nMissing values:")
print(df.isna().sum())
print("\nExact duplicate rows:", df.duplicated().sum())
print("\nDescriptive statistics:")
print(df.describe(include="all").T)

# TODO: add domain-specific cleaning and analysis.
# TODO: validate metric definitions and document findings.
