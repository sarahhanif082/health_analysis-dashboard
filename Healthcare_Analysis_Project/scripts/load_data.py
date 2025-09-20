import pandas as pd
from sqlalchemy import create_engine

# 1. Load raw data (absolute path or correct relative path)
df = pd.read_csv(r"C:\Users\dell\Desktop\Healthcare_Analysis_Project\data\healthcare_dataset.csv")

# (Optional) Clean column names
df.columns = [c.strip().replace(" ", "_") for c in df.columns]

# 2. Connect to MySQL (update your MySQL username/password)
engine = create_engine("mysql+pymysql://root:sara123@localhost:3306/healthcare_db")


# 3. Upload DataFrame to MySQL
df.to_sql("patient_admissions", engine, if_exists="append", index=False)

print("✅ Data uploaded successfully to MySQL!")
