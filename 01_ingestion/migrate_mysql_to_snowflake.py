from dotenv import load_dotenv
import os
import pandas as pd
from sqlalchemy import create_engine, inspect
from snowflake.sqlalchemy import URL

# Load environment variables from .env file
load_dotenv()

# Fetch from .env - mySQL
host = os.getenv('DB_HOST')
user = os.getenv('DB_USER')
password = os.getenv('DB_PASSWORD')
database = os.getenv('DB_NAME')

SF_ACCOUNT = os.getenv('SF_ACCOUNT')
SF_USER = os.getenv('SF_USER')
SF_PASSWORD = os.getenv('SF_PASSWORD')
SF_DATABASE = os.getenv('SF_DATABASE')
SF_SCHEMA = os.getenv('SF_SCHEMA')
SF_WAREHOUSE = os.getenv('SF_WAREHOUSE')

# 1. MySQL Connection (Source)

# Replace with your local MySQL credentials
mysql_engine = create_engine(f"mysql+mysqlconnector://{user}:{password}@{host}/{database}")


# 2. Snowflake Connection (Destination)

# Replace the placeholders with your actual Snowflake details
sf_url = URL(
    account=SF_ACCOUNT,
    user=SF_USER,
    password=SF_PASSWORD,
    database=SF_DATABASE,
    schema=SF_SCHEMA,
    warehouse=SF_WAREHOUSE
)
sf_engine = create_engine(sf_url)

# 3. Migrate the tables
# tables = ['Album', 'Artist', 'Customer', 'Invoice', 'Track']
inspector = inspect(mysql_engine)
tables = inspector.get_table_names()

failed_tables = []
for t in tables:
    try:
        print(f"Transferring {t}...")
        # Read from MySQL
        df = pd.read_sql(f"SELECT * FROM {t}", mysql_engine)
        print(f"--- {t} finished.")
    
    except Exception as e:
        # Write to Snowflake (lowercase table names are standard in dbt)
        df.to_sql(t.lower(), sf_engine, index=False, if_exists='replace', method='multi')
        failed_tables.append(t)


if not failed_tables:
    print("\n✅ Success! All Chinook data is now in the Cloud.")
else:
    print(f"\n⚠️ Completed with errors. The following tables failed: {failed_tables}")