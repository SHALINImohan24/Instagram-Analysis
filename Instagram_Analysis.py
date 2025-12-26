import mysql.connector
import pandas as pd

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="accord",
    database="instagram"
)

query = "SELECT * FROM instagram_posts WHERE reach > 0"
df = pd.read_sql(query, conn)

# DROP INVALID DATE COLUMNS
df.drop(columns=['upload_date'], inplace=True)

print(df.info())
print(df.isnull().sum())

df.to_csv("Instagram_Final_Cleaned.csv", index=False)
print("FINAL CSV SAVED ✅")

